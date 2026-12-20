Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797740680;
	b=X1kSN6Bqeum7Xmw7bkbfNflSEytHmbAtEcFqS7KHjsmwlZc298icvaxrnLS2bFt5hpv3
	 jDzXDaCaiBpQOF12FkNpwD73Bg2W01/KeD0xcH9jQeWRVWJwRj4hWzjHtVSmuQ9Jmi+Hb
	 mD3mWWbtAIOUkP2Vv2b4Qp/5PCpDu4zwx8CWIO3j1D+i3bBvaDPETQThU+ky65qhrc8fJ
	 8kAx0oDEBwe7Em7Awb16LdEvhU0svPhMjBN3a0NeLUIcZrmo9P0m6joTL2kh6CUe73WFk
	 HhwL+aV9YDFPxWjZe5Y8Kyhd3gBsULBKkDCwtcojWJVmdy2w+YMuu0R1I/o3zZCE4xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K90bOzLn3p7LugL16RUVtMN6IcgKl5iQF8Vfi24ZA98=;
	b=iHkJp2/LHgthLWhTbhjLuddnVYiW/zx78OhtRvCHsAi0gCamwLdSFGwfvNtNRvP44bh8
	 /sUz4M3oqyGTHYKRhFr7IQeEUEyZMdJHj6Ck1gyQfPjfwmUX8Bk2KbxrAQzfSS9VBC3XS
	 ofTnguIf6XAm2/JxDUxjpCqbdX+t04bA3rVDj1T3KHTM1VYVu8PpbimUax8Bm4fYIDUMh
	 G8B0pro5h7zWIJe9w3FZYWs+p/fsI3HS/hFsZzhSKsUc7g5S1Ezr4WpI6E2SsSpsGAzTH
	 u0d1IMLXuKdFOrA3jW2Z4UdQzwd3PSsUDxc/fBF7+5WvtqKqVDUDxoL7+sLuSfXIkqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veEz9pa+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548BC606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veEz9pa+
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-483c607ccb4so2142861fac.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:24:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797740679; cv=none;
        d=google.com; s=arc-20260327;
        b=hVUqu1XxXUrn/q/+Zr8WxyDFeCNZLrZisBLpqJ32KmpDsgnpsR/a9Bv0sFzQ+JeN2z
         vsN9szMTRnXUyr1sQyF6pQK+YFNU1CK17lJnzvJXA3/1SNX5p/ivuKGhYxGvDEXZIz55
         gGKE6ROWbtxckOPhx0EbjTO1j72pS1fhcvjGhaVykQRFzgC2ZF62WX+R5MLyV2YLG3BK
         ymQZrKttUJNo87vyxEeccigci2CUOdP9ubC/xuZVyQKvxgyP1jj/1tI8x9QnnT8Fs/iO
         9Yh6OxlWx80Cyw6iFOtUUeqkPapWM+80qGj32+X0L2+KIvcFQ9uTbNrpR0/6JeY5BVNP
         NBAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K90bOzLn3p7LugL16RUVtMN6IcgKl5iQF8Vfi24ZA98=;
        fh=qn0qAtmxxXrEHVG0f+lGVxLuHJYCo5u9nP00OoIPDLk=;
        b=b3Mjv7W4TikSynEOfri8dPeMqXv5j3OxwO7nI31sKweDQEHJvG78uEJp3bmwKUDd7G
         NPos3iMdyaR9fV14HJ637BvmQ88SxTBKQCPJq7Y5dYNha0gVOzwQFzCVrTfVSG+L9qIG
         DIvlDSfbnMitL7w5LrcNuCkRAyBRyg4C3M8bEt0Y379IynRbzBltdEtkX/rfyYH2cvSI
         VXVpa0iiHEhWU23UKencZWwAYdnCvZV+AEyBdtAFlFDBGAvHXTHGUqSXgRDzn23yAy7P
         i0KMSXn4GCHWAuvt2di5olFncV5C4nu6ehiha2t14XV4HxzfC6ia4dbTN4e5KdYYR6TJ
         yHNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740679; x=1798345479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K90bOzLn3p7LugL16RUVtMN6IcgKl5iQF8Vfi24ZA98=;
        b=veEz9pa+K1xHjtt5lk3GDCFprOXk2T2WpeUGpIiD956GkOiTvuEmAP11tckj//RAV6
         HA+DKrs3ndLu6FfYZj1dk8aAn7MHV5CfW6+8cn+yN5D4OrycuSttgfUoRcjXfr5TkOwM
         CrlrUVxVW2815kpd5hYyktrPlfAtOM33QKBmzYeGu+3xE65JeQ49/KcSOb3ocuZz3UqL
         QINXwWlbRIoWi9czIdv8D6fwPCqe8EuQuqMm9E4QShbiP1x1nMTwa68irNy2Pbo+Q5C7
         aS2Rl+GksOVG24zgB4fP6cxyasnIKH56nD9g0qC8oU+cxqVqgeHthU8/9jPNUccZhMCf
         TBrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740679; x=1798345479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K90bOzLn3p7LugL16RUVtMN6IcgKl5iQF8Vfi24ZA98=;
        b=2II7DWJAmBaVGn6kOVvMw3Pxpy5x1ln486mI5NtK8JCT2QBGBONuALtGcfJOZ0wOXh
         J00G3uLeyg6sLrzG113SCGw8PAlwRpF9WfK14DBh3GAMDkkHvyOj+fwVhHuElP7bBAh8
         nqcES+JOuEixgP+Ty/exMDM5MM40ssGpmD6S8Y2IdqdbfH4wuhDT9Wqvykrmvvcsxxyv
         mrk+ZhIYWr5wRbMZLxYTftfcEo9eIykY/5T+mIreNqIpfjnjbZ5O43cwUii1i2NMzay9
         NEnCeUIZyX3LwqlXgwLyxGTExnSXrhXgD1g912TbBvayV6zbA91waDbAnLqKvpOl1OrH
         bTdQ==
X-Forwarded-Encrypted: i=1; AL+hErFMpmgRlMfzlAa2HKDAGO4YnQa/wqvmdzvYcSG/cDdOF+yWhyblzBDln/wFey6ODkO2fZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh9GRUQ76PY88cBa6zKrEZBM+Lzhe6KUC5jtDCulIrSpv9+EW7
	PMnbLvEu8XpdO6fa69H8O20f13fHHdvzAon8+tdIvuGxegtMcupj4qoIU5aNEIYPZphxs12CJ9q
	tmXfkkxmwLtSDVWSSKg3RGT7onHSkpbov61Se
X-Gm-Gg: AZFdTZcEMYCVLWBqxLtSkveLrHNcQYv2uy8qOLljG3i9QAeCJ3lMn4E26p8TptfMGqA
	gotTNb4zy/nvx69GCZX4Q5BF2PTbg5LMqyJEY+qTgCCT1EsE26XQjSNDJT8u5M3BpxJFrtyRTQA
	f5uxu47uQa8jbmlxKzmT0hUdwk2WCEuQCHCF6byemgCJ/HDr1G1lxa5Yx6OLHOXQRWt9jKzue+Q
	YpJV3T1gkvJELTQiQmEbuE0yk2BxctOqcOtH1AD42BjI4gDiPBUpSA0sNm583ftNjJfBs2QOMx5
	myC9d5bSn3zr4ZBFo+15fwn16mzYOZV48zvNCbEXty30VMgy6xOPmeNLciunME5rLa+EcEHsQba
	TwOdpYWbwqDd2aYKOIXz9VZtOg2kRNbeeOXm1ZXtdZlHRNx3QBqHyhwFmPQADSn+HJSlINFF+cI
	OKBrHzxpysdgUIlPNC5rWOCJmuR4zY274chhlYRt3tkcF6kWK71DM+/U3xZTHNYwv24BDkguHoz
	kkge9SB
X-Received: by 2002:a05:6808:6401:b0:56a:608:c445 with SMTP id
 5614622812f47-58542f1deacmr2770167b6e.51.1797740679128; Sat, 19 Dec 2026
 20:24:39 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <pull.2361.v2.git.1797623296.gitgitgadget@gmail.com> <54848ca4cef2e6f38182b51111e5ca4ca076ba77.1797623296.git.gitgitgadget@gmail.com>
 <xmqqcxqxlszi.fsf@gitster.g>
In-Reply-To: <xmqqcxqxlszi.fsf@gitster.g>
From: Elijah Newren <newren@gmail.com>
Date: Sat, 19 Dec 2026 20:24:28 -0800
X-Gm-Features: Aa3M54owf51SsrKJEem_j3KtWFyyR-wOt-m6hBKoVeK_4neOD-FmPNPGNV1C1Ic
Message-ID: <CABPp-BHyhsRaqLXS=8+vPu4LrcMrnb+NkP=TBKAfBxsSum33=g@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_v2_2=2F2=5D_commit=2Dgraph=3A_don=E2=80=99t_write_stale?=
	=?UTF-8?Q?_parent_positions_when_merging_layers?=
To: Junio C Hamano <gitster@pobox.com>
Cc: =?UTF-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>, 
	git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>, Patrick Steinhardt <ps@pks.im>, 
	Taylor Blau <me@ttaylorr.com>, =?UTF-8?Q?Patrick_L=C3=BChne?= <patrick@luehne.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:49=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> "Patrick L=C3=BChne via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > With bb5da75d61 (commit: use commit graph in
> > `lookup_commit_reference_gently()`, 2026-02-16), merge_commit_graph()
> > may keep such a commit in some cases, but the write would later fail
> > with a different error (=E2=80=9Cunable to parse commit=E2=80=9D). Even=
 then, this
> > doesn=E2=80=99t solve the issue because the commit can still be dropped=
, causing
> > its children to be written with a wrong parent.
>
> When a child has already been read from the commit graph,
> insert_parent_or_die() creates the parent via lookup_commit(), so
> peel_object_ext() sees OBJ_COMMIT and skips odb_read_object_info().
> With bb5da75d61, lookup_commit_reference_gently() then parses the parent
> from the commit graph with '.maybe_tree' set to NULL, and
> write_graph_chunk_data() later fails inside repo_parse_commit_no_graph()
> when it unparses the commit and tries to read it from the object
> database.  When no child has been read first, peel_object_ext() still
> fails and merge_commit_graph() drops the parent.
>
> > The root cause is that the commit graph data slab is global, so cached
> > positions aren=E2=80=99t tied to the chain they were read from. As fixi=
ng that
> > requires a larger refactoring, leave a NEEDSWORK comment about it above
> > find_commit_pos_in_graph().
>
> Nicely diagnosed.
>
> > +/*
> > + * NEEDSWORK: The commit graph data slab is global, so a cached positi=
on
> > + * is not tied to the commit graph it was read from. Making the slab p=
art
> > + * of struct commit_graph would prevent positions from being resolved
> > + * against the wrong chain and make the range check below unnecessary.
> > + */
> >  static int find_commit_pos_in_graph(struct commit *item, struct commit=
_graph *g, uint32_t *pos)
> >  {
> >       uint32_t graph_pos =3D commit_graph_position(item);
> > -     if (graph_pos !=3D COMMIT_NOT_FROM_GRAPH) {
> > +     if (graph_pos !=3D COMMIT_NOT_FROM_GRAPH &&
> > +         graph_pos < g->num_commits + g->num_commits_in_base) {
> >               *pos =3D graph_pos;
> >               return 1;
> >       } else {
>
> Putting the range check inside find_commit_pos_in_graph() is much
> cleaner than checking at each write callsite.
>
> OK.  I didn't see anything dubious in the patch, but can others validate
> that everything brought up in the discussion for the previous iteration
> is now covered?

I went back through the v1 thread; as far as I can tell, everything
raised there is either addressed in v2 or was resolved in discussion:

 - OID ordering (Patrick S.): kept 'sort -c' by agreement; string
   comparison in 'test' only became POSIX in 2024. [1]

 - Test setup (Patrick S.): kept it as-is; checking for the exact
   missing-parent error catches a setup that no longer hits it. [1, 2]

 - Tests with the fix (Patrick S., Stolee): squashed the three
   wrong-parent tests into 2/2.

 - Log and comments (Patrick S., Junio): command lines are quoted,
   and 2/2 extends the test helper comment instead of rewriting it.

 - Wrong parent (Patrick S.): 2/2 explains that the stale position
   names whatever commit now occupies it, or is invalid if past the
   end of the chain. The author confirmed this happens when the merge
   drops a parent whose object it can't look up. [3]

 - Range check (Patrick S.): moved into find_commit_pos_in_graph();
   out-of-range cached positions fall back to an OID lookup.

 - Global slab (Patrick S.): a NEEDSWORK records the per-graph refactor
   as follow-up work.

 - Release timing (Elijah): the v2 cover says this isn't a 2.98
   regression and doesn't need fast-tracking.

[1] <ayJSNXnaHu23rkcO@pks.im>
[2] <32b59c43-c20e-4f15-8e30-f3e791af0960@luehne.de>
[3] <ffcd02a4-35be-4161-be18-c578560988f5@luehne.de>
