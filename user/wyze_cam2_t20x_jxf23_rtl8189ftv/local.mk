# Slim Tailscale so it fits the 16 MB Wyze Cam v2 (T20X) flash.
#
# This override file is parsed BEFORE package/tailscale/tailscale.mk, so the
# values below are complete overrides (they repeat the recipe's defaults).

# Build only the daemon. The ~25 MB CLI is left out of flash and lives on the SD card.
override TAILSCALE_BUILD_TARGETS = cmd/tailscaled

# Strip symbol table / DWARF and keep the recipe's version stamps.
override TAILSCALE_LDFLAGS = -s -w \
	-X tailscale.com/version.longStamp=1.104.2 \
	-X tailscale.com/version.shortStamp=1.104.2

# Omit optional Tailscale subsystems not wanted on a locked-down camera:
# no exit node, no Taildrop, no Serve/Funnel, no Tailscale SSH, no Drive/Kube,
# no web client, no metrics/logtail, etc.
override TAILSCALE_TAGS = \
	ts_omit_clientupdate \
	ts_omit_iptables \
	ts_omit_acme \
	ts_omit_advertiseexitnode \
	ts_omit_advertiseroutes \
	ts_omit_appconnectors \
	ts_omit_androidbin \
	ts_omit_aws \
	ts_omit_bird \
	ts_omit_clientmetrics \
	ts_omit_cloud \
	ts_omit_completion \
	ts_omit_completion_scripts \
	ts_omit_dbus \
	ts_omit_desktop_sessions \
	ts_omit_dnsresolvecache \
	ts_omit_drive \
	ts_omit_gro \
	ts_omit_identityfederation \
	ts_omit_kube \
	ts_omit_linkspeed \
	ts_omit_logtail \
	ts_omit_networkmanager \
	ts_omit_oauthkey \
	ts_omit_portlist \
	ts_omit_posture \
	ts_omit_relayserver \
	ts_omit_resolved \
	ts_omit_routecheck \
	ts_omit_runtimemetrics \
	ts_omit_sdnotify \
	ts_omit_serve \
	ts_omit_serviceclientprefs \
	ts_omit_ssh \
	ts_omit_synology \
	ts_omit_syspolicy \
	ts_omit_systray \
	ts_omit_taildrop \
	ts_omit_useexitnode \
	ts_omit_usermetrics \
	ts_omit_wakeonlan \
	ts_omit_webbrowser \
	ts_omit_webclient
