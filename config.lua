-- SGU Mobile configuration
-- This file contains project defaults only. It does not control game lights yet.

return {
    version = "1.1.0-dev",
    command = "sgudiag",
    diagnostics = {
        check_samp_api = true,
        check_ui_api = true,
        check_audio_api = true
    },
    lights = {
        enabled = false,
        backend = "unavailable",
        note = "A verified NeoMLoader vehicle-light API is required."
    }
}
