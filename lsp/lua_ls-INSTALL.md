
# How to install lua_ls

## On Mac
```bash
brew install lua_language_server
```

## On Linux
```bash
curl -L -o lua_language_server.tar.gz https://github.com/LuaLS/lua-language-server/releases/download/3.19.1/lua-language-server-3.19.1-linux-x64.tar.gz \
&& mkdir ~/.local/share/lua_language_server
&& tar -C ~/.local/share/lua_language_server -xzf lua_language_server.tar.gz \
&& chmod +x ~/.local/share/lua_language_server/bin/lua-language-server
```

then add "~/.local/share/lua_language_server/bin/lua-language-server" to path
