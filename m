Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666958;
	b=mTp7GPZl9Ht6jC+ps3yGs6iGFXgIPY93SzKEV/6tTxdh2va11/3gXsdjQgYPpXVf9aGK
	 yDLZw0oNMl2DgTCnNCzCLE73IUTbhaSejpFPHux61d+WXXfU0A3yWDwEUbZluHWkIePcK
	 nXEVcRJRe6xreFZxaDSiZ+UMS5h9301cT/NIiBxsbPxZmr6ir3yLJYz1sJZ3QmItQd1pn
	 L13rG5ijaOI/BvLlprvlcA3lS4XaZtxHey0ywozCAxu7HZ2n/2l2JjfJaWGLaka59pD8j
	 oCM4MGd1ZzY/pY3RTM8fP1rTGqDto6KLWYfyXtro/u/oqs+hoxg07a1tlceUHttN62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666958;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7RjpYUQ/LI5KLvoniEhdQxAec5SXTfMQnx7EqBjI/yI=;
	b=eKGnMo5MvQya/cPUeo6JyJ99QjChQXoHjp5TtDr4t22zDNvNu5kNH/5nLilJWSBf3NOB
	 j28+BnxJuJ86AinhjPND+j/+GipH5DatP0tjmu4vZEp2DJ7FlXJugtmi2RjzTPc+Z9kBO
	 xgTIKqbcPY08o2IQ5WvsbmjfGIKFEXBqtk3fA7zSvkDUPnPDRGDesQopsmllX/P0ou7V+
	 c7XyEE0hlMfjmTJ6L5m49rXdKZOJ/JUlLj1h6WRAgXzVJuY8sLQ5cHSXMsg44ZlxTnALG
	 QoBuUeTccLG/eXOQUNe3AZF8SJEsYT4EaODNolRW84o/IeGeeT/sHIh51k9yFnhHOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzi1vNH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C95E606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 21:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzi1vNH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FE11F000DB;
	Wed, 30 Dec 2026 21:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666957;
	bh=7RjpYUQ/LI5KLvoniEhdQxAec5SXTfMQnx7EqBjI/yI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qzi1vNH3JwtT2LhGv5O8RMnxjnOuknSGthZ4XsnDB+Tan4gZWBCixHZT2N+QuUPmL
	 NiCC09RmkTlj2n+OAuF7e0u5umvPL4No/9VEv6zNyCRjbnju5gm0mxk0ZkBq6XHIBq
	 15qTI4pei2QfYf4gJmhVX++GZoVcELBFkvYBC0R6XQKsGd1edDjKNrrb+db4h3b4uf
	 nuhN4aRkxUg0HIGhQZr9VOinJv7Rfxal4PD9ca52FHetHAKCbWXFx4lbuAxke4GWEa
	 xwpMOMsCOKzskc69FUbf4oyMHZgMv0TmHL4DI4YiqVysw/ZwgbEtcyyDQx+giZ+wGx
	 RCCICTHiJHnzA==
Date: Wed, 30 Dec 2026 22:42:34 +0100
From: Alejandro Colomar <alx+git@kernel.org>
To: Omri Sarig <omri.sarig13@gmail.com>
Cc: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>, git@vger.kernel.org, 
	ben.knoble@gmail.com
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azVxiytZYfTJM-Zg@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
 <azJznXX_mNY7Ql9B@devuan>
 <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>
 <azURRv5WWu6h6FYP@devuan>
 <32728c59-8db9-4ac4-86a6-e45f9ffae21a@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="eijbrs7vmfitcnsb"
Content-Disposition: inline
In-Reply-To: <32728c59-8db9-4ac4-86a6-e45f9ffae21a@gmail.com>


--eijbrs7vmfitcnsb
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+git@kernel.org>
To: Omri Sarig <omri.sarig13@gmail.com>
Cc: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>, git@vger.kernel.org, 
	ben.knoble@gmail.com
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azVxiytZYfTJM-Zg@devuan>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
 <azJznXX_mNY7Ql9B@devuan>
 <54fa1f7a-c22d-4c46-a8e4-a8efe940a733@gmail.com>
 <azURRv5WWu6h6FYP@devuan>
 <32728c59-8db9-4ac4-86a6-e45f9ffae21a@gmail.com>
MIME-Version: 1.0
In-Reply-To: <32728c59-8db9-4ac4-86a6-e45f9ffae21a@gmail.com>

Hi Omri,

> Date: 2026-12-30 21:55:34+0100
> From: Omri Sarig <omri.sarig13@gmail.com>
>
> Hi Alex,
>=20
> On 30/12/2026 15.16, Alejandro Colomar wrote:
> > Hi Omri,
> >
> >> Date: 2026-12-30 10:02:38+0100
> >> From: Omri Sarig <omri.sarig13@gmail.com>
> >>
> > [...]
> >> As Oswald wrote, it seems that we are replicating the same discussion =
that was
> >> done on
> >> https://lore.kernel.org/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJB=
f79RCNzgg@mail.gmail.com/T/#u
> >>
> >> To me, it seems that different developers (and workflows) have differe=
nt
> >> preferences regarding the date, and this is what causes the different
> >> preferences here.
> >>
> >> In workflow that consider the author-date as the "relevant metadata", =
it makes
> >> perfect sense to always print this one, and I believe this is why both=
 `git
> >> log --pretty=3Dreference`, and `git blame` are showing it.
> > What workflow makes the author date relevant at all in git-blame(1)?
>=20
>=20
> The workflow that Peff and Junio mentioned in the other thread, where
> the author-date is the date that patch was sent to the mailing list, and
> the committer-date is the time the maintainer happened to pick up the
> patch.
>=20
> In this workflow, the author-date is the relevant one (much closer to
> the time that someone other than the author looked at the code), while
> the committer-date is more arbitrary, and can be less relevant.
>=20
> When looking at the git-blame output, I might want to know when the
> change was created, not necessarily when it was committed.

git-blame(1) is for figuring out which commit introduced a given change
in a line (or a group of lines).

If you already know which commit introduced the change, you want to see
that commit with git-show(1), and git-blame(1) becomes irrelevant.
Before you try to go to the mailing list to investigate why a patch was
applied, you'll certainly use git-show(1), perhaps with --pretty=3Dfuller,
to see both the author and the comitter, to ask them both, and you'll
also want to check the commit message for links or Message-ID tags (or
other email addresses).

git-blame(1) is for when you still don't know which commit introduced
a change (and thus, you don't know either whether it was the last change
to a line, or a previous one).

Why would you want to use git-blame(1) if you know which commit
introduced a change?  And why would you want to use git-blame(1) to
check which commit introduced the *last* change to a line?  Why is that
*last* change relevant at all to you?

git-blame(1) shows the last commit to a line, as a useful tool to be
used as part of a deeper research of which commit introduced a given
change (perhaps a bug; not necessarily the last change).  The fact that
it shows the last change is right as part of a linear search, where you
advance backwards one blame at a time.  Not because the last change to
a line is relevant to programmers at all (why would it be?).

git-bisect(1) is a heavier tool for this, and if the change is very old,
or the repository is very non-linear, it might be more interesting to
use it.  But for many repositories, git-blame(1) is very efficient for
finding the origin of a bug.

> > git-blame(1) is a very specific tool for working on applied patches, and
> > not on mailing list patches.  I work with patches on mailing lists, and
> > still find the author date irrelevant, and very especially in
> > git-blame(1). =20
>=20
>=20
> This is fair, but other people do find it as the more relevant one.
>=20
>=20
> > git-blame(1) is meant to work the commit graph linearly,
>=20
>=20
> Can you maybe expand on that point?=C2=A0 I'm not sure I understand where
> this is coming from, or why would git-blame be the right tool for this
> task.

git-blame(1) is, by design, meant to be used as part of a linear search.
Why would the *last* commit that changed a given line of code be
interesting if not as part of a linear search?  The last commit that
changed a line is otherwise irrelevant to a programmer.

When was the last time you were interested in the last commit that
changed a given line if not as part of a linear search of an older
commit?  It might be that the first change is the one you're looking
for, in a repository with very few changes, but normally, when
investigating a bug that wasn't introduced $yesterday, you'll want to go
backwards by more than one change.

> > and for that we need a commit order, which is represented by the commit
> > date.
>=20
>=20
> There isn't any guarantee that committer-date will create a linear list
> of changes to the file you're inspecting.=C2=A0 This will work in a
> rebase/squash workflow, where your graph is linear, however, this is not
> the case when your graph includes merge commits.

That means that if I work on a project with a complex git history, I'll
need be careful about it, and manually bisect a little bit.  Or perhaps
give up and use git-bisect(1).  It's still useful, though, as parts of
the git history will still be relatively linear.

And in repositories where merge commits happen rarely if ever, I'll have
a guarantee that the commit date is a commit order.

> An example where your workflow is giving wrong results (using
> committer-date) is the git repository itself. If you
> run `git blame b8df996a24bc06948c56486b388fbc1434fcb18b --
> builtin/add.c` and look at the dates, you'll notice that the 2 most
> recent changes to the file were done in:
>=20
> - ecdda043e0 (odb/transaction: add transaction finalize interface,
> =C2=A0 2026-08-21) - line 474, for example
> - d0ee845a71 (builtin/add.c: replace run_command() with direct
> =C2=A0 apply_all_patches() call, 2026-07-11) - line 28, for example
>=20
> Going with your original workflow, you'll run `git blame ecdda043e0^ --
> builtin/add.c` and expect to see the changes done by d0ee845a71 there.
> However, this will not be the case, because d0ee845a71 was actually
> applied to the file after ecdda043e0, through their respective merges.
>=20
> In this case, both committer-date and author-date are not going to
> enable your workflow.

Again, please clarify why/when you use git-blame(1), and why would you
be interested in the last commit that modified a line of code if not for
linearly searching something older, and why would the author date be
relevant while searching for something older.

> The tool that will enable a workflow of walking the commit graph is
> git-log, as Ben mentioned.=C2=A0 git-log already contains a lot of filter=
ing
> flags (the mentioned `-S`, `-G` as well as `-L` for example), so I
> believe it should provide exactly what you're looking for.
> Can you maybe elaborate on why you find this workflow inefficient,
> compared to the blame workflow?

Because when using git-blame(1), I often don't know what to look for.
I only know the current state of the code.  I search linearly backwards
for the changes that happened to some code, and I may need to adapt the
regex to each change, depending on how much the line changed each time,
until I find what I was looking for.

Here's an example of me finding when musl libc added support for "e" in
fopen(3):

        alx@devuan:~/src/musl/libc/master$ grepc fopen .
        ./include/stdio.h:FILE *fopen(const char *__restrict, const char *_=
_restrict);
        ./src/stdio/fopen.c:FILE *fopen(const char *restrict filename, cons=
t char *restrict mode)
        {
                FILE *f;
                int fd;
                int flags;

                /* Check for valid initial mode character */
                if (!strchr("rwa", *mode)) {
                        errno =3D EINVAL;
                        return 0;
                }

                /* Compute the flags to pass to open() */
                flags =3D __fmodeflags(mode);

                fd =3D sys_open(filename, flags, 0666);
                if (fd < 0) return 0;
                if (flags & O_CLOEXEC)
                        __syscall(SYS_fcntl, fd, F_SETFD, FD_CLOEXEC);

                f =3D __fdopen(fd, mode);
                if (f) return f;

                __syscall(SYS_close, fd);
                return 0;
        }

        alx@devuan:~/src/musl/libc/master$ grepc __fmodeflags .
        ./src/stdio/__fmodeflags.c:int __fmodeflags(const char *mode)
        {
                int flags;
                if (strchr(mode, '+')) flags =3D O_RDWR;
                else if (*mode =3D=3D 'r') flags =3D O_RDONLY;
                else flags =3D O_WRONLY;
                if (strchr(mode, 'x')) flags |=3D O_EXCL;
                if (strchr(mode, 'e')) flags |=3D O_CLOEXEC;
                if (*mode !=3D 'r') flags |=3D O_CREAT;
                if (*mode =3D=3D 'w') flags |=3D O_TRUNC;
                if (*mode =3D=3D 'a') flags |=3D O_APPEND;
                return flags;
        }
        ./src/internal/stdio_impl.h:hidden int __fmodeflags(const char *);

        alx@devuan:~/src/musl/libc/master$ git blame -- src/stdio/__fmodefl=
ags.c | grep CLOEXEC
        892cafff6 (Rich Felker 2012-10-24 21:16:06 -0400 11)    if (strchr(=
mode, 'e')) flags |=3D O_CLOEXEC;

        alx@devuan:~/src/musl/libc/master$ git show 892cafff6 | grep -e CLO=
EXEC -e ^diff | head -n5
        diff --git a/src/internal/stdio_impl.h b/src/internal/stdio_impl.h
        diff --git a/src/stdio/__fmodeflags.c b/src/stdio/__fmodeflags.c
        +       if (strchr(mode, 'e')) flags |=3D O_CLOEXEC;
        diff --git a/src/stdio/fopen.c b/src/stdio/fopen.c
        -       if (strchr(mode, 'e')) flags |=3D O_CLOEXEC;

        alx@devuan:~/src/musl/libc/master$ git blame 892cafff6^ -- src/stdi=
o/fopen.c | grep CLOEXEC
        8582a6e9f (Rich Felker 2012-09-29 18:09:34 -0400 20)    if (strchr(=
mode, 'e')) flags |=3D O_CLOEXEC;

        alx@devuan:~/src/musl/libc/master$ git log -1 8582a6e9f
        commit 8582a6e9f25dd7b87d72961f58008052a4cac473
        Author: Rich Felker <dalias@aerifal.cx>
        Date:   Sat Sep 29 18:09:34 2012 -0400

            add 'e' modifier (close-on-exec) to fopen and fdopen

            this feature will be in the next version of POSIX, and can be u=
sed
            internally immediately. there are many internal uses of fopen w=
here
            close-on-exec is needed to fix bugs.

This is trivial to do with git-blame(1), and non-trivial with anything
else.

> > Please clarify: what is the use of the author date in the git-blame(1)
> > output, in any workflow you can imagine?
>=20
> I'm all in for discussing the default/available dates that commands
> should present, and as I mentioned in the other thread, I personally
> also prefer the committer-date everywhere. However, I don't see any
> difference between the blame command and the other date-showing
> commands, so I don't see a reason to make this change specifically for
> this command, while preserving the other commands as-is.

Of course, if we change it for git-blame(1), we should also change it
for the rest.  What I'm trying to argue is that for git-blame(1)
specifically, the only date that makes any sense is the commit date
And since both are relevant in the other places, and here only the
commit date is relevant, choosing the commit date for everything would
be the right choice.


Cheers,
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--eijbrs7vmfitcnsb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1esQACgkQ64mZXMKQ
wqlJdA/8Dhh9WGHPXdOpqPbHSHJFyz91uw8LruAz196S9Qvdn6S6C2EHX4lahzEc
MiJ7tB5iTDs5dg45nVaO1VBkPKiV47SYM+SOY3UTDs43Hgl/yy6iF52PFmPBMOcw
qK8BpymmiUETwcEHEfTh9jGDEuP2EJSzzCCIbVwyi7OPD7CWZykdRV0IrnbrZfGs
2NJcJYsEo9OFtsTHg7d0RwHJeONQPl4TQ6Ye/bEDkOp2suNqBNvA8TSXl0Rw7Q3H
cSmcc5AF4DtgUvK48SPK2cuIhr2AHfKc4zO/obXN9kulvviO8IBMrIhVvbh5/lpI
PrJHratIdyt1y/cFwttjoy0uXuGt25SPucOuaIBnr3DhWmuuhW6y2bXOC/bHF/LY
q8ycgqyU7VOFFlUPMStjzvX2Jw1YAp5AEcsJiZNGUAEBXoYFuVqIK3Z3aSrtpMQJ
FIEewi7C5A4hpPOs/6PF5x+PzEkxFWFIwwh5Zgzy4FmMqioVTEKEiM/1yWA6VUKH
7xz8W6jXBPo+xG4PYftTYi2w8HFBKHIt4JxqJq+PG9G9MvjJLbgv1hHJ6jkjh2ZZ
QdrjtDxBQErFwcijv+SCW3HQgBR/2S53DaZ1mDgOw/rg42FcA5WspIXQdZ3dg5fL
oRFB+jiTatCP1a5HTbPWoNdqhq+IDDGR5e1Ji6Ij/4LPsohg+Bw=
=a5yS
-----END PGP SIGNATURE-----

--eijbrs7vmfitcnsb--
