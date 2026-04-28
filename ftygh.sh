current_workspace=$(/opt/homebrew/bin/aerospace list-workspaces --focused) \
prev_mon_workspace=${(P)mon-var} \
mon_workspaces=$(/opt/homebrew/bin/aerospace list-workspaces --monitor focused) \
if [[ $current_workspace == zH* ]]; then \
mon_var=AERO_LAST_WORKSPACE_$(/opt/homebrew/bin/aerospace list-monitors --focused --format %{monitor-id}) \
if echo $mon_workspaces | grep -qx $prev_mon_workspace; then \
/opt/homebrew/bin/aerospace workspace $prev_mon_workspace \
fi \
else \
export "$prev_mon-workspace=$current_workspace" \
echo $mon_workspaces | grep 'zH' | head -n 1 | /opt/homebrew/bin/aerospace workspace --wrap-around --stdin next \
fi

current_workspace=$(/opt/homebrew/bin/aerospace list-workspaces --focused)
mon_workspaces=$(/opt/homebrew/bin/aerospace list-workspaces --monitor focused)

mon_var=AERO_LAST_WORKSPACE_$(/opt/homebrew/bin/aerospace list-monitors --focused --format %{monitor-id})
prev_mon_workspace=${(P)mon_var}

if [[ $current_workspace == zH* ]]; then
    if echo "$mon_workspaces" | grep -qx "$prev_mon_workspace"; then
        /opt/homebrew/bin/aerospace workspace "$prev_mon_workspace"
    fi
else
    export "$prev_mon_workspace=$current_workspace"
    echo "$mon_workspaces" | grep 'zH' | head -n 1 | /opt/homebrew/bin/aerospace workspace --wrap-around --stdin next
fi


current_workspace=$(/opt/homebrew/bin/aerospace list-workspaces --focused)
mon_workspaces=$(/opt/homebrew/bin/aerospace list-workspaces --monitor focused)

mon_var="AERO_LAST_WORKSPACE_$(/opt/homebrew/bin/aerospace list-monitors --focused --format %{monitor-id})"

eval "prev_mon_workspace=\$$mon_var"

if echo "$current_workspace" | grep -q "^zH"; then
    if echo "$mon_workspaces" | grep -qx "$prev_mon_workspace"; then
        /opt/homebrew/bin/aerospace workspace "$prev_mon_workspace"
    fi
else
    eval "export $mon_var=\"$current_workspace\""
    echo "$mon_workspaces" | grep 'zH' | head -n 1 | /opt/homebrew/bin/aerospace workspace --wrap-around --stdin next
fi

current_workspace=$(/opt/homebrew/bin/aerospace list-workspaces --focused)\nmon_workspaces=$(/opt/homebrew/bin/aerospace list-workspaces --monitor focused)\nmon_var=\"AERO_LAST_WORKSPACE_$(/opt/homebrew/bin/aerospace list-monitors --focused --format %{monitor-id})\"\neval \"prev_mon_workspace=$mon_var\"\nif echo \"$current_workspace\" | grep -q \"^zH\"; then\nif echo \"$mon_workspaces\" | grep -qx \"$prev_mon_workspace\"; then\n/opt/homebrew/bin/aerospace workspace \"$prev_mon_workspace\"\nfi\nelse\neval \"export ${mon_var}=\\\"${current_workspace}\\\"\"\necho \"$mon_workspaces\" | grep \"zH\" | head -n 1 | /opt/homebrew/bin/aerospace workspace --wrap-around --stdin next\nfi


current_workspace=$(/opt/homebrew/bin/aerospace list-workspaces --focused)\nmon_workspaces=$(/opt/homebrew/bin/aerospace list-workspaces --monitor focused)\nmon_var=\"AERO_LAST_WORKSPACE_$(/opt/homebrew/bin/aerospace list-monitors --focused --format %{monitor-id})\"\neval \"prev_mon_workspace=\\$${mon_var}\"\n\nif echo \"$current_workspace\" | grep -q \"^zH\"; then\n  if echo \"$mon_workspaces\" | grep -qx \"$prev_mon_workspace\"; then\n    /opt/homebrew/bin/aerospace workspace \"$prev_mon_workspace\"\n  fi\nelse\n  eval \"export ${mon_var}=\\\"${current_workspace}\\\"\"\n  echo \"$mon_workspaces\" | grep \"zH\" | head -n 1 | /opt/homebrew/bin/aerospace workspace --wrap-around --stdin next\nfi