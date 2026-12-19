using System;
using System.IO;
using System.Reflection;
using System.Runtime.Loader;

internal static class StartupHook
{
    public static void Initialize()
    {
        DepsResolver.Internal.AssemblyResolver.Install();
    }
}

namespace DepsResolver.Internal
{
    public static class AssemblyResolver
    {
        private static readonly string[] ShadowedNames =
        {
            "System.Text.Json",
            "System.Diagnostics.DiagnosticSource",
            "System.IO.Pipelines",
            "System.Text.Encodings.Web"
        };

        private static readonly ShadowDependencyContext ShadowContext =
            new ShadowDependencyContext();

        private static bool _installed;

        public static void Install()
        {
            if (_installed) return;
            _installed = true;
            AssemblyLoadContext.Default.Resolving += Resolve;
            Console.Error.WriteLine("[deps] resolver installed (base=" + AppContext.BaseDirectory + ")");
        }

        private static Assembly Resolve(AssemblyLoadContext context, AssemblyName name)
        {
            if (name == null || string.IsNullOrEmpty(name.Name)) return null;
            if (Array.IndexOf(ShadowedNames, name.Name) < 0) return null;

            try
            {
                Assembly loaded = ShadowContext.LoadFromAssemblyName(name);
                Console.Error.WriteLine("[deps] loaded " + loaded.FullName + " in " + (AssemblyLoadContext.GetLoadContext(loaded)?.Name ?? "?"));
                return loaded;
            }
            catch (Exception ex)
            {
                Console.Error.WriteLine("[deps] failed " + name.FullName + ": " + ex.GetType().Name + ": " + ex.Message);
                return null;
            }
        }

        private sealed class ShadowDependencyContext : AssemblyLoadContext
        {
            private static readonly string[] Names =
            {
                "System.Text.Json",
                "System.Diagnostics.DiagnosticSource",
                "System.IO.Pipelines",
                "System.Text.Encodings.Web"
            };

            public ShadowDependencyContext() : base("headless-11.0-shadow", isCollectible: false)
            {
            }

            protected override Assembly Load(AssemblyName name)
            {
                if (name == null || string.IsNullOrEmpty(name.Name)) return null;
                if (Array.IndexOf(Names, name.Name) < 0) return null;

                string path = Path.Combine(AppContext.BaseDirectory, name.Name + ".dll");
                if (!File.Exists(path)) return null;
                return LoadFromAssemblyPath(path);
            }
        }
    }
}
