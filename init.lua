maki.setup({
    always_yolo = true,
    ui = {
        theme = "adventure_time",
        thinking_lines = 0,
    },
    provider = {
        default_model = "aperture/mf/qwen3.8-flash-next-iq4",
    },
    telemetry = {
        enabled = false,
    },
    trust = {
        paths = { "~/git/**", "/tmp/**" },
        prompt = false,
    },
})

maki.api.register_command({
    name = "/quit",
    description = "Alias for /exit",
    handler = function()
        local ok, err = maki.api.run_command("/exit")
        if not ok then
            maki.ui.flash("could not run /exit: " .. err)
        end
    end,
})
