# Wlogout

Wlogout открывает меню управления сеансом и питанием. Через него можно
заблокировать экран, выйти из Hyprland, отправить компьютер в сон или
гибернацию, перезагрузить или выключить его.

Меню вызывается кнопкой питания на [Waybar](../waybar/README.md).
В [layout](.config/wlogout/layout) каждой кнопке назначены команда и клавиша.
Внешний вид задают [style.css](.config/wlogout/style.css) и [иконки](.config/wlogout/icons/).

Выход из сеанса вызывает `uwsm stop` так же, как Caps Lock + M в Hyprland с keyd.
