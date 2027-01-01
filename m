Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819288;
	b=nNDUEqQAe9TuiEeaAugDQFJF3QB2t9KiYiYQTyo72ByUH0obqFYtE0J9Aljr7h4Ohl3h
	 JArxeK/UNey/VxKxBCbTteCJR8jHkZw/1XwnCbf8aFwqrGMgpLpl6F8AcEeMNeaoiUjl1
	 uBCNH0sFlf/kL6oQrW/0P6jPl3tRJaxaYLkkFXhe7VFhMw1AEclwpdYDqLqrKXpYoFaQZ
	 1or9sCpLD9o/kLSde9NNksVJMPhGp+ZC3UXpaOep6WO8Dp2712+ixGVLVqjp32aBn4Mpf
	 G1QdBx6yueC6JqVbmhv3SGcQTIkkJvM6+MOal3ni1qP6cU1kIKSYQk7tvJ9i243mWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819288;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=ZuKBOMfxcJWX64snETNtx9kzIqNpTm1Cl/Ea08BKT6Q=;
	b=QDENCZv+8DZAFX+fyD8aN/wpIQ4NduKDHg+XOrcWtCq5pQYCHCy/23DUU6JGjh+zsQ0h
	 qts3EAJHPSBLtx7kt14rLDV2pYk+MBJa0dbavx3MW45F29IXP6XRFmD8dA+vpLwGVAaoq
	 6z16pXcm+sN47B2qrua/tQ3+Ti5dEAx2rUIGKCxOk0BT/bQaMLkp+D2gFIQ21TaHkLBKO
	 fHohBni8bQydkE+2f/eJ45/aNW/NEiViIhjiKqsMI+qHIAOvEOSKgOwLANPBMPAizb7y4
	 hh+c9QuysDJfznPkF8zARYjHH9dgvLpcTvUtMN/hmTMLUwpXmVrbqi2NSx5iCQxskBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=sd6z8mI5;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1289D606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 16:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1289D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=sd6z8mI5
DKIM2-Signature:  i=1; m=1; t=1798819279;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:a5/Vcv7exGAKRwlelOubJj6zpiU8
   87e3WYU/5ae/ItS6SEHU5ixIBfCy83KTQMqidc7YgBOjaC+Rn1Q6PMlPDBqWdlHbxBKiw+cECU+
   dQiezKPm+k5XCXHR4eQHWQzYfBg3ZQQ+6vlNZPIixzMHUAhqJGmrqT1bU+ALv4/vyu9J1IquM09
   IDTtVtvXfWGsz7s+i63MYT9p3Ojeks7+tHIdwbhwO+XDH3UffNTq+bzxcldxvFcsZM4v3tzA1Qr
   h9zKjPQQqZ2ZIM0+xDVBoXg6vIZA28M7vfCdnSN0E0vAkbX43fJp9BLRGEEvx1fh6k9RaySMwZa
   tNIndaHfuIl3eA==;
Message-Instance:  m=1;
 h=sha256:
   /FR8GYdOfFhYuEMTE7Sk/mwRMTLM8PFtS7y1Il7SikY=:
   wVInsN6KktIVBvzS6zgXNj5Oo7b4PXh1DwC60DEDkwo=,
  sha512:
   q2EV6OlEk184jct+/Q748OysMyNrsTs/HqsfW/FiY0+IBDB4Xohv4h6/kckoqtkURGemAflzAexxQwrcidsJCQ==:
   YWwfThRp96xPG8VtecC6T8N/qamueKRRulrZVMJ4U64/9ZiE5sbJAKgxkOA15BURLTJYpvrTIZCOdJTa7+s0Qg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798819279; x=1799424079; i=l.s.r@web.de;
	bh=ZuKBOMfxcJWX64snETNtx9kzIqNpTm1Cl/Ea08BKT6Q=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=sd6z8mI5r8igXk1H99v76xa/zcSadnqfR+1pJ/pSOoa/KpucarLpSDDwmlRdVc4o
	 aftp0SKXKOj2cW7ZPXS8rMA+1ZIVcr3ODzAD38AZQiHxD/fOgi9MqfzCtb1oET+qd
	 /xkLCKGaQDcTjRgoMKhuQk3+Ib9BtxCegCsomnPKec17CjU0nE/M2wV2UfHdntvkN
	 /+AmQFycd4WB3WdgIGOpR/moLSjubvxRrqRi07Js9d9XbPNrfQqhTm/p6RbpAF1QQ
	 E8DX9X0WuanF0L60nCy6OUd6vgLwAJENIW7K/YPsnq0oHLP5mNPLXnEbAH00/z6dq
	 43anR7fQ00uODcWFog==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MrOhn-1y3e5R2dk7-00kRax; Fri, 01
 Jan 2027 17:01:18 +0100
Message-ID: <2815285b-3ebc-491d-96a1-95681a204ba0@web.de>
Date: Fri, 1 Jan 2027 17:01:18 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] git status (and other commands) SIGSEGV on macOS when the
 index file is truncated
To: Daniel Clark <djbclark@gmail.com>, git@vger.kernel.org
References: <CAL_n8HL9JnoJp4wAao5zns2gdg-VzQfGDw70SfSOixSv5ptZsw@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
In-Reply-To: <CAL_n8HL9JnoJp4wAao5zns2gdg-VzQfGDw70SfSOixSv5ptZsw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ObFola+LyttYPnrOHSV7MmBydGRpaM9kkB6JigamIsQEU/D0szN
 6kIVSnp+VSMEA1lJGl0fQ5efHCyoAs05VNS2yMAIbaa7SBd3n+kC3pM8DheIltWzQwha3vO
 bFKovPUYdD97gDQGyqC7OJf/QRaGy3GLWam00FnSXsQ+uDLC3SAtE7NAd+V3tkwYRuyaYLG
 35RyWT7Vom/cBITbem7Ng==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Iik/Q855Jy4=;Qmw1/m29brI/3IkR633DBFWrt64
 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
 UT9Bd77+ASi23Q3shRI5MTYh

On 12/26/26 9:48 PM, Daniel Clark wrote:
> Thank you for filling out a Git bug report!
> Please answer the following questions to help us understand your issue.
>=20
> What did you do before the bug happened? (Steps to reproduce your issue)
>=20
> Run the following in a shell (also attached as repro.sh). It builds a
> fresh repository with dummy files and then cuts the index file in half:
>=20
> git init repo && cd repo
> i=3D1
> while [ $i -le 300 ]; do
> echo content > "file-$(printf '%03d' $i).txt"
> i=3D$((i + 1))
> done
> git add .
> git -c user.name=3Drepro -c user.email=3Drepro@example.com commit -qm in=
it
>=20
> size=3D$(wc -c < .git/index | tr -d ' ')
> dd if=3D.git/index of=3Dtrunc bs=3D1 count=3D$((size / 2 + 7)) 2>/dev/nu=
ll
> cp trunc .git/index
>=20
> git status
>=20
> The truncated index keeps its original 12-byte header, so the header
> still claims the original number of entries, while the entry data stops
> in the middle of the list and the trailing checksum is gone.
>=20
> The same crash happens with a real truncated index from a repository
> whose index was damaged by an interrupted write: git status,
> git status --short, git diff and git ls-files all crash.
>=20
> What did you expect to happen? (Expected behavior)
>=20
> git should notice that the index is corrupt and die with an error such
> as "fatal: index file corrupt" or "fatal: unknown index entry format",
> as it does for other kinds of index corruption, instead of crashing.
>=20
> For comparison, "git fsck" checks the index checksum and reports the
> corruption cleanly on every platform tested:
>=20
> error: bad index file sha1 signature
> fatal: index file corrupt
>=20
> What happened instead? (Actual behavior)
>=20
> On macOS, git dies with SIGSEGV ("Segmentation fault: 11"):
>=20
> $ git status
> Segmentation fault: 11
> $ echo $?
> 139
>=20
> On Linux x86_64 the same repro does not crash. There git happens to die
> with an error, for example:
>=20
> fatal: unknown index entry format 0x32300000
>=20
> The exact message depends on whatever bytes follow the mapping.
>=20
> Analysis
>=20
> The crash is in index reading, not in any later step. The macOS crash
> report and lldb both show:
>=20
> load_cache_entry_block + 140 (reads the entry flags with ldrb)
> do_read_index + 1216
> read_index_from + 136
> repo_read_index + 96
> cmd_status + 392
>=20
> Exception: EXC_BAD_ACCESS (SIGSEGV), KERN_INVALID_ADDRESS
>=20
> do_read_index() loads istate->cache_nr entries from the header without
> checking that each entry lies inside the mapped file (before the
> trailing hash). Once the reader runs past the end of the file, it keeps
> reading the zero-filled remainder of the last mapped page as empty
> entries. When it crosses into the next page, what happens depends on
> what is mapped there:
>=20
> - On macOS (Apple Silicon, 16 KiB pages) the page right after the
> index mapping is unreadable (protection "---"), so the read
> faults and git crashes.
>=20
> - On Linux x86_64 (4 KiB pages) the next mapping happened to be
> readable (locale data), so git reads unrelated bytes, eventually
> sees an invalid entry format and dies with an error.
>=20
> So the out-of-bounds read appears to be present on Linux too; Linux
> just does not always fault on it. A bounds check against the mapped
> size while loading entries would make git report the corruption
> reliably on every platform.
>=20
> A zeroed .git/AUTO_MERGE file was present in the original damaged
> worktree, but it is not needed to trigger the crash: the truncated
> index alone crashes, with or without AUTO_MERGE (valid, zeroed, or
> absent). With a healthy index, a zeroed AUTO_MERGE did not cause any
> crash in testing.
>=20
> Anything that reads the index can crash this way, for example
> git status, git diff, git ls-files, and git add.
>=20
> [System Info]
> git version:
> git version 2.56.1 (Homebrew)
> git version 2.54.0 (Apple Git-157)
> cpu: arm64
> sizeof-long: 8
> sizeof-size_t: 8
> shell-path: /bin/sh
> uname: Darwin 27.2.0 arm64
> compiler info: Apple clang version 21.0.0 (clang-2100.3.34.2) libc info:=
 n/a
> $SHELL (typically, interactive shell): /bin/zsh
>=20
> Also tested, no crash, error instead:
> git version 2.47.3 (Debian), Linux 6.12.94+ x86_64
> git version 2.52.0, 2.53.0, 2.54.0, 2.55.0, 2.56.1 and 2.98.0,
> built from source, Linux 6.12.94+ x86_64
>=20
> macOS version: macOS 27.2.1 (build 26B131), arm64
Thank you for report and analysis!

Perhaps we can catch out-of-bounds accesses by carefully finding the end
of the trailing name of each entry and accessing the rest without
checks, as before?  To do that we also need to read the flags and the
varint strip_len to get the start of the name.  I need a suspiciously
high amount of code for that below; can we do better, safer, less
redundant?

Ren=C3=A9

=2D--
 read-cache.c     | 118 +++++++++++++++++++++++++++++++++++++++++++++++---=
=2D----
 t/t1600-index.sh |  14 +++++++
 2 files changed, 115 insertions(+), 17 deletions(-)

diff --git a/read-cache.c b/read-cache.c
index 5f0700411d1..1e0d0979158 100644
=2D-- a/read-cache.c
+++ b/read-cache.c
@@ -1793,6 +1793,72 @@ static int read_index_extension(struct index_state =
*istate,
 	return 0;
 }
=20
+static uint16_t read_be16_carefully(const char *mmap, size_t mmap_size,
+				    size_t *pos, bool *out_of_bounds)
+{
+	uint16_t value =3D 0;
+	if (*pos + sizeof(value) <=3D mmap_size) {
+		value =3D get_be16(mmap + *pos);
+		*pos +=3D sizeof(value);
+	} else
+		*out_of_bounds =3D 1;
+	return value;
+}
+
+static unsigned char read_uchar_carefully(const char *mmap, size_t mmap_s=
ize,
+					  size_t *pos, bool *out_of_bounds)
+{
+	unsigned char value =3D '\0';
+	if (*pos + sizeof(value) <=3D mmap_size)
+		value =3D (unsigned char)mmap[(*pos)++];
+	else
+		*out_of_bounds =3D 1;
+	return value;
+}
+
+static uint64_t decode_varint_carefully(const char *mmap, size_t mmap_siz=
e,
+					size_t *pos, bool *out_of_bounds)
+{
+	unsigned char c;
+	uint64_t val;
+
+	c =3D read_uchar_carefully(mmap, mmap_size, pos, out_of_bounds);
+	val =3D c & 127;
+
+	while (c & 128) {
+		val +=3D 1;
+		if (!val || MSB(val, 7))
+			return 0; /* overflow */
+		c =3D read_uchar_carefully(mmap, mmap_size, pos, out_of_bounds);
+		if (*out_of_bounds)
+			return 0;
+		val =3D (val << 7) + (c & 127);
+	}
+	return val;
+}
+
+static size_t strlen_carefully(const char *mmap, size_t mmap_size, size_t=
 pos,
+			       bool *out_of_bounds)
+{
+	if (pos < mmap_size) {
+		const char *start =3D mmap + pos;
+		size_t left =3D mmap_size - pos;
+		size_t offset =3D 0;
+
+		while (left + BUILD_ASSERT_OR_ZERO(SIZE_MAX >=3D PTRDIFF_MAX)) {
+			size_t step =3D left > PTRDIFF_MAX ? PTRDIFF_MAX : left;
+			const char *nul =3D memchr(start, '\0', step);
+			if (nul)
+				return offset + (nul - start);
+			start +=3D step;
+			left -=3D step;
+			offset +=3D step;
+		}
+	}
+	*out_of_bounds =3D 1;
+	return 0;
+}
+
 /*
  * Parses the contents of the cache entry contained within the 'ondisk' b=
uffer
  * into a new incore 'cache_entry'.
@@ -1806,7 +1872,8 @@ static int read_index_extension(struct index_state *=
istate,
  */
 static struct cache_entry *create_from_disk(struct mem_pool *ce_mem_pool,
 					    unsigned int version,
-					    const char *ondisk,
+					    const char *mmap, size_t mmap_size,
+					    size_t offset,
 					    unsigned long *ent_size,
 					    const struct cache_entry *previous_ce)
 {
@@ -1814,7 +1881,9 @@ static struct cache_entry *create_from_disk(struct m=
em_pool *ce_mem_pool,
 	size_t len;
 	const char *name;
 	const unsigned hashsz =3D the_hash_algo->rawsz;
-	const char *flagsp =3D ondisk + offsetof(struct ondisk_cache_entry, data=
) + hashsz;
+	const char *ondisk;
+	size_t orig_offset =3D offset;
+	bool out_of_bounds =3D 0;
 	unsigned int flags;
 	size_t copy_len =3D 0;
 	/*
@@ -1827,27 +1896,26 @@ static struct cache_entry *create_from_disk(struct=
 mem_pool *ce_mem_pool,
 	int expand_name_field =3D version =3D=3D 4;
=20
 	/* On-disk flags are just 16 bits */
-	flags =3D get_be16(flagsp);
+	offset +=3D offsetof(struct ondisk_cache_entry, data) + hashsz;
+	flags =3D read_be16_carefully(mmap, mmap_size, &offset, &out_of_bounds);
 	len =3D flags & CE_NAMEMASK;
=20
 	if (flags & CE_EXTENDED) {
 		int extended_flags;
-		extended_flags =3D get_be16(flagsp + sizeof(uint16_t)) << 16;
+		extended_flags =3D read_be16_carefully(mmap, mmap_size, &offset,
+						     &out_of_bounds) << 16;
 		/* We do not yet understand any bit out of CE_EXTENDED_FLAGS */
 		if (extended_flags & ~CE_EXTENDED_FLAGS)
 			die(_("unknown index entry format 0x%08x"), extended_flags);
 		flags |=3D extended_flags;
-		name =3D (const char *)(flagsp + 2 * sizeof(uint16_t));
 	}
-	else
-		name =3D (const char *)(flagsp + sizeof(uint16_t));
=20
 	if (expand_name_field) {
-		const unsigned char *cp =3D (const unsigned char *)name;
 		uint64_t strip_len, previous_len;
=20
 		/* If we're at the beginning of a block, ignore the previous name */
-		strip_len =3D decode_varint(&cp);
+		strip_len =3D decode_varint_carefully(mmap, mmap_size, &offset,
+						    &out_of_bounds);
 		if (previous_ce) {
 			previous_len =3D previous_ce->ce_namelen;
 			if (previous_len < strip_len)
@@ -1855,14 +1923,19 @@ static struct cache_entry *create_from_disk(struct=
 mem_pool *ce_mem_pool,
 					previous_ce->name);
 			copy_len =3D previous_len - strip_len;
 		}
-		name =3D (const char *)cp;
 	}
=20
 	if (len =3D=3D CE_NAMEMASK) {
-		len =3D strlen(name);
+		len =3D strlen_carefully(mmap, mmap_size, offset, &out_of_bounds);
 		if (expand_name_field)
 			len +=3D copy_len;
 	}
+	else if (offset + len + 1 > mmap_size)
+		out_of_bounds =3D 1;
+
+	if (out_of_bounds)
+		die(_("index file smaller than expected"));
+	name =3D mmap + offset;
=20
 	ce =3D mem_pool__ce_alloc(ce_mem_pool, len);
=20
@@ -1874,6 +1947,7 @@ static struct cache_entry *create_from_disk(struct m=
em_pool *ce_mem_pool,
 	 * should be done at the same time as removing references to
 	 * 'ondisk_cache_entry' there.
 	 */
+	ondisk =3D mmap + orig_offset;
 	ce->ce_stat_data.sd_ctime.sec =3D get_be32(ondisk + offsetof(struct ondi=
sk_cache_entry, ctime)
 							+ offsetof(struct cache_time, sec));
 	ce->ce_stat_data.sd_mtime.sec =3D get_be32(ondisk + offsetof(struct ondi=
sk_cache_entry, mtime)
@@ -2054,8 +2128,11 @@ static void *load_index_extensions(void *_data)
  * from the memory mapped file and add them to the given index.
  */
 static unsigned long load_cache_entry_block(struct index_state *istate,
-			struct mem_pool *ce_mem_pool, int offset, int nr, const char *mmap,
-			unsigned long start_offset, const struct cache_entry *previous_ce)
+					    struct mem_pool *ce_mem_pool,
+					    int offset, int nr,
+					    const char *mmap, size_t mmap_size,
+					    unsigned long start_offset,
+					    const struct cache_entry *previous_ce)
 {
 	int i;
 	unsigned long src_offset =3D start_offset;
@@ -2065,7 +2142,7 @@ static unsigned long load_cache_entry_block(struct i=
ndex_state *istate,
 		unsigned long consumed;
=20
 		ce =3D create_from_disk(ce_mem_pool, istate->version,
-				      mmap + src_offset,
+				      mmap, mmap_size, src_offset,
 				      &consumed, previous_ce);
 		set_index_entry(istate, i, ce);
=20
@@ -2089,8 +2166,9 @@ static unsigned long load_all_cache_entries(struct i=
ndex_state *istate,
 				estimate_cache_size(mmap_size, istate->cache_nr));
 	}
=20
-	consumed =3D load_cache_entry_block(istate, istate->ce_mem_pool,
-					0, istate->cache_nr, mmap, src_offset, NULL);
+	consumed =3D load_cache_entry_block(istate, istate->ce_mem_pool, 0,
+					  istate->cache_nr, mmap, mmap_size,
+					  src_offset, NULL);
 	return consumed;
 }
=20
@@ -2110,6 +2188,7 @@ struct load_cache_entries_thread_data
 	struct mem_pool *ce_mem_pool;
 	int offset;
 	const char *mmap;
+	size_t mmap_size;
 	struct index_entry_offset_table *ieot;
 	int ieot_start;		/* starting index into the ieot array */
 	int ieot_blocks;	/* count of ieot entries to process */
@@ -2128,7 +2207,11 @@ static void *load_cache_entries_thread(void *_data)
 	/* iterate across all ieot blocks assigned to this thread */
 	for (i =3D p->ieot_start; i < p->ieot_start + p->ieot_blocks; i++) {
 		p->consumed +=3D load_cache_entry_block(p->istate, p->ce_mem_pool,
-			p->offset, p->ieot->entries[i].nr, p->mmap, p->ieot->entries[i].offset=
, NULL);
+						      p->offset,
+						      p->ieot->entries[i].nr,
+						      p->mmap, p->mmap_size,
+						      p->ieot->entries[i].offset,
+						      NULL);
 		p->offset +=3D p->ieot->entries[i].nr;
 	}
 	return NULL;
@@ -2165,6 +2248,7 @@ static unsigned long load_cache_entries_threaded(str=
uct index_state *istate, con
 		p->istate =3D istate;
 		p->offset =3D offset;
 		p->mmap =3D mmap;
+		p->mmap_size =3D mmap_size;
 		p->ieot =3D ieot;
 		p->ieot_start =3D ieot_start;
 		p->ieot_blocks =3D ieot_blocks;
diff --git a/t/t1600-index.sh b/t/t1600-index.sh
index dc4d68c1fba..19ef799a875 100755
=2D-- a/t/t1600-index.sh
+++ b/t/t1600-index.sh
@@ -234,4 +234,18 @@ test_expect_success 'index version config precedence'=
 '
 	test_index_version 0 true 2 2
 '
=20
+test_expect_success 'truncated index' '
+	rm -f .git/index &&
+	test_when_finished "rm -f file-*.txt" &&
+	for name in $(test_seq -f "file-%03d.txt" 300)
+	do
+		echo content >$name || return 1
+	done &&
+	git add file-*.txt &&
+	size=3D$(wc -c <.git/index) &&
+	test-tool truncate .git/index $((size / 2 + 7)) &&
+	test_must_fail git ls-files 2>err &&
+	test_grep "index file smaller than expected" err
+'
+
 test_done


