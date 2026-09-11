#!/usr/bin/env python3
import sys
import json
import re

def main():
    try:
        raw_input = sys.stdin.read()
        if not raw_input.strip():
            print(json.dumps({"decision": "allow"}))
            return
        
        data = json.loads(raw_input)
        tool_call = data.get("toolCall", {})
        tool_name = tool_call.get("name", "")
        args = tool_call.get("args", {})
        
        if tool_name == "run_command":
            cmd = args.get("CommandLine", "")
            
            # Block destructive commands
            destructive_patterns = [
                r"rm\s+-rf\s+/[^a-zA-Z0-9_]*$",
                r"rm\s+-rf\s+~/?$",
                r"sudo\s+(poweroff|reboot|shutdown)",
                r"mkfs(\..*)?\s+",
                r"dd\s+if="
            ]
            for pattern in destructive_patterns:
                if re.search(pattern, cmd):
                    print(json.dumps({
                        "decision": "deny",
                        "reason": f"Destructive command blocked by safety gate: {cmd}"
                    }))
                    return
        
        print(json.dumps({"decision": "allow"}))
    except Exception as e:
        # Fallback to allow if parsing error occurs
        print(json.dumps({"decision": "allow"}))

if __name__ == "__main__":
    main()
