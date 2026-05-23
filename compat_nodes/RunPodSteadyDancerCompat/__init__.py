class Int:
    @classmethod
    def INPUT_TYPES(cls):
        return {
            "required": {
                "value": ("INT", {"default": 0, "min": -2147483648, "max": 2147483647, "step": 1})
            }
        }

    RETURN_TYPES = ("INT",)
    RETURN_NAMES = ("INT",)
    FUNCTION = "execute"
    CATEGORY = "RunPod/compat"

    def execute(self, value):
        return (int(value),)


class TextInput_:
    @classmethod
    def INPUT_TYPES(cls):
        return {"required": {"text": ("STRING", {"default": "", "multiline": True})}}

    RETURN_TYPES = ("STRING",)
    RETURN_NAMES = ("text",)
    FUNCTION = "execute"
    CATEGORY = "RunPod/compat"

    def execute(self, text):
        return (str(text),)


class MarkdownNote:
    @classmethod
    def INPUT_TYPES(cls):
        return {"required": {"text": ("STRING", {"default": "", "multiline": True})}}

    RETURN_TYPES = ()
    FUNCTION = "execute"
    OUTPUT_NODE = True
    CATEGORY = "RunPod/compat"

    def execute(self, text):
        return {}


NODE_CLASS_MAPPINGS = {
    "Int": Int,
    "TextInput_": TextInput_,
    "MarkdownNote": MarkdownNote,
}

NODE_DISPLAY_NAME_MAPPINGS = {
    "Int": "Int",
    "TextInput_": "Text Input",
    "MarkdownNote": "Markdown Note",
}
