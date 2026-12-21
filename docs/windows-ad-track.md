# The Windows Active Directory track (optional, Go further)

Step 17's graded work uses **Samba's Active Directory-compatible directory** in the lab, on any laptop, and covers only the Kerberos, LDAP and delegation weaknesses that behave the same in Samba and in Windows. Real companies run Windows Active Directory, which has more: certificate services, Group Policy and paths that only exist there. This track is how you meet them. It is **optional and never graded**.

## What you need

One of:

- **An x86 laptop with 32 GB of memory,** running a small Windows lab such as [GOAD](https://github.com/Orange-Cyberdefense/GOAD) in its "Light" form (a few Windows servers). Windows Server and Windows 11 evaluation copies are free for a limited time.
- **A short-lived cloud lab** on a bootcamp-only cloud account, built from the same project, **deleted as soon as you finish**. It costs money while it runs; set a budget alert first.

Apple Silicon Macs can't run these Windows images in the lab; use the cloud option.

## The rails still hold

- The Windows lab is **your own lab**, so add its network to `SCOPE.md` (a new `net` line, reviewed by you) before any command touches it, and remove it when you delete the lab.
- It must be **as sealed as Valmora HQ:** no route to your home network, and in the cloud, no public address on any Windows machine and access only from your own address.
- Synthetic users and passwords only. Never join a real machine or account to it.

## What to explore

The Windows-only paths step 17 leaves out, each taken through [the loop](the-loop.md) like any finding: certificate services misconfigurations (the ESC families), Group Policy abuse, and the full attack-path graph in BloodHound CE. Write them up in `step-17-passwords-and-the-directory/windows-track.md`.

---

[Back to step 17](../step-17-passwords-and-the-directory/) · [Back to the README](../README.md)
