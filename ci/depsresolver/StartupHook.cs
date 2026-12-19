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

            string path = Path.Combine(AppContext.BaseDirectory, name.Name + ".dll");
            Console.Error.WriteLine("[deps] resolving " + name.FullName + " from " + path + " exists=" + File.Exists(path));
            if (!File.Exists(path)) return null;
            try
            {
                Assembly loaded = context.LoadFromAssemblyPath(path);
                Console.Error.WriteLine("[deps] loaded " + loaded.FullName);
                return loaded;
            }
            catch (Exception ex)
            {
                Console.Error.WriteLine("[deps] failed " + name.FullName + ": " + ex.GetType().Name + ": " + ex.Message);
                return null;
            }
        }
    }
}
