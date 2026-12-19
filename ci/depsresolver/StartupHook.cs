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
        }

        private static Assembly Resolve(AssemblyLoadContext context, AssemblyName name)
        {
            if (name == null || string.IsNullOrEmpty(name.Name)) return null;
            if (Array.IndexOf(ShadowedNames, name.Name) < 0) return null;

            string path = Path.Combine(AppContext.BaseDirectory, name.Name + ".dll");
            if (!File.Exists(path)) return null;
            try
            {
                return context.LoadFromAssemblyPath(path);
            }
            catch
            {
                return null;
            }
        }
    }
}
