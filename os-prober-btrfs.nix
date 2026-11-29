os-prober-btrfs: final: prev: {
  os-prober = prev.os-prober.overrideAttrs (previousAttrs: {
    patches = (previousAttrs.patches or []) ++
    map (x: os-prober-btrfs + x) [
      /os-prober-frugalware.diff
      /os-prober-mdraidfix.patch
      /os-prober-btrfsfix.patch
      /os-prober-bootpart-name-fix.patch
      /os-prober-mounted-partitions-fix.patch
      /os-prober-factor-out-logger.patch
      /os-prober-factored-logger-efi-fix.patch
      /os-prober-umount-fix.patch
      /os-prober-grub2-parsefix.patch
      /os-prober-grepfix.patch
      /os-prober-gentoo-fix.patch
      /os-prober-grub2-mount-workaround.patch
      /fix-blkid-path.patch
      /grub-initrd-generation-fix.diff
      /grub-initrd-generation-fix.hook.diff
    ];
  });
}