{ ... }:
{
  environment.sessionVariables = {
    NODE_REPL_HISTORY = "$XDG_STATE_HOME/node_repl_history";

    NPM_CONFIG_INIT_MODULE = "$XDG_CONFIG_HOME/npm/config/npm-init.js";
    NPM_CONFIG_CACHE = "$XDG_CACHE_HOME/npm";
  };
}
