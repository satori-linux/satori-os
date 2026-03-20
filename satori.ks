# Satori Linux
# A high-performance Linux Distribution built for developers (based on fedora)
# https://github.com/satori-linux

%include fedora-live-base.ks
%include fedora-workstation-common.ks

part / --size 10240 

%post

# set livesys session type
sed -i 's/^livesys_session=.*/livesys_session="gnome"/' /etc/sysconfig/livesys

flatpak remote-add --if-not-exists flathub \ https://flathub.org/repo/flathub.flatpakrepo

echo "satori" > /etc/hostname
%end
