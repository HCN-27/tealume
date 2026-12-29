# Tealume: системные конфиги дистрибутива имеют приоритет над /etc/xdg,
# но пользовательские (~/.config) по-прежнему важнее всего.
case ":${XDG_CONFIG_DIRS:-/etc/xdg}:" in
  *:/usr/share/tealume/xdg:*) ;;
  *) export XDG_CONFIG_DIRS="/usr/share/tealume/xdg:${XDG_CONFIG_DIRS:-/etc/xdg}" ;;
esac
