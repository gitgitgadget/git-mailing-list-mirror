Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375913;
	b=LW3/F06vCsN0vDQWQGZVKzX/1sUxO3dDlNGkDNxQSHZljtudLQOzxS3bSTxUBsncHNxz
	 rIxUk0eW+nXwOyDYsvO0CAG1YdAP+NR/2arP4Fv9fqE/ZZSFtboe0ilrY1CjRMERbiPKX
	 cW+sGY1p/crYeS49ChOxnOhbHY46lgApZv0CR4NNDBEP8+1vLAyCWhfURVwYDxFgmP3SJ
	 hbMdsPI4H5YRyQz3//GL/MTTTBjl8DVCctUZhUkEGcERMGbtRc48j8vUYNH2KGOCYJuG9
	 9eP9AfVJjUlTr532PvaHa0l7Xk9wEOtsk35cf8qvyaAp6tYnm3gmVZtxqfC2Boe5owQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hng6LmSKwBHY6PhCJftQ64a6H/+fg4+O+wYGzGs06Xc=;
	b=mdy1sXx/g5slxgC7y9dTK4iwKtNFuMCSWwUSoEW07+rKYwd9a/iVQZhIOp7NxEMnQ27v
	 rIzVuSF3VJltvOrR2YwM3lXRzoWQOvVeFhutebnbULNmhf+IADiFflg8oIIvBo83j6gXP
	 KFXOOCrPvMKq2r3jreEay2GcAgkdpB5Zsx6caJjJjNbe1yG0xxgDs3lFDcyS/uN9Wq/4k
	 SginXalsvc6Ta/cKJQou92kdRdNo9hbLchLIABl6nAkx9fgv1e204Xivvz3Lvm033kWFb
	 wrxyZ+BUFS/pVQZEhLRq+YoJMGiYwTeNAwvPrVgDJ3i3TnEYvrPdceHCGSNCwM1k6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruGApw33;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35980606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35980606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruGApw33
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so1318085e9.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798375911; x=1798980711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hng6LmSKwBHY6PhCJftQ64a6H/+fg4+O+wYGzGs06Xc=;
        b=ruGApw33NaAAdeOKDsWtWay3rRxf8TQJKgy1RB/EDUdCQ6d1RvLbx+neVAV34DYy9f
         aHLCOazDm7MVKY7pRjcM0gfCtIgRfhq1HfRjsXBvp9/lub9mVoEIVxi+0XcBv3uzY8W6
         Z+Ja4eWDewzgxxEB7nyBG+3x2wWw7AouQsIhkC/yYMCEm8fQq/Y/5ho2S4ZSTZ1YhHb+
         2b8ZdjIsP4nlgi3VU9Tt2wMb6665/udSCK9u6NCjLUy6i7kSneuuVdKqg8dybcQWqm3g
         kho1IngrI+/wr7pv8d8DzQ/YNffVkcNorhFmce+MJmft26aFxRiYcpEoY5Qs7ScBMqjS
         fluA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798375911; x=1798980711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hng6LmSKwBHY6PhCJftQ64a6H/+fg4+O+wYGzGs06Xc=;
        b=lxI0bY3IOC81MoWDmKD75/R53lFERUZS/6DYYFRvm4FJyGHi/G+qi4hrJoDw3dWRNP
         PZWDOieHGTurTac1Po24RH0n3nvqUJNzEcrO+k1vJWBOohFa1tka/PPcH3oQHzsCeKeG
         BNKwofOYRkG0dVfdYnF8/16fmioFrHR4H7CjQEjhDyRhid5iIxC88k+BXRhNGGkuNV7V
         dSOq0jZIv478fi7h+ytNOQFFaBPeZNA/GMspjbofjGmsa37O/4hSjjuj0NeLEmgdGzeo
         EnEl2y9o1CNYX4WqlE5ZovZTdq/aQW6A1ubJDaBIG7+p0pNlX7AKB0/sH8ayy8YZ4qwU
         H3RA==
X-Gm-Message-State: AB4q+uGjrQ0EwcDQdKzbaNLB6gQTRWIZehSnp14f0rzTSr0bEdJk28EB
	YeCPQr2hmGg1sosENgNa7iM6p5G/Wf61iHXbipnVed5cYSAXml6vI9Jk+gRmtQ==
X-Gm-Gg: AZFdTZdULqdlXZdiz4qs5iVaZJ/R85fKnxl/KbEwhMnRxDFfD4B7lXALGA39ng4IRtJ
	BLAh3NMWLLGjKZa9GesfuRn62hcTcZTYO1jveSTyJ2N/NWnL8LkBz2w4Ay1muIE90J+ByWioFml
	ZqXLb6yjcfYyDzsBRtFPFPU7rT3NhIkpdersa4wjl0NnOCoj91aTjjKNenfJIS4pf4obDz3HXLx
	1IYXDvLogexij87cEGxoKdzepsjBDm4R4NhKNLUVIotJ5DohKYRN+IEHx3aA+8cnmau7OvMwPAP
	U5h6MA6GxhI4wonMl/+X8cAyc7G0LyTQd0Sd+XosIqV4KQPQ/oyHSjkOMIDhiMG3ZUL6IGfEfZv
	MaFp33xcSJDwELJ9W6AJVnwiHS+N1pGVUYv2HkqfgbJ0HACXCzB/cQBD2OMM/DQ1yBRakCNI/Vn
	445p9NTyV2H0PlUPRUjD/2LwqnE8IcDBKstXzoAq6bMpifO9+Oo6dZIa6NB2QNL0mPat6+10Hkk
	+2ZK+9/salxALoYR7FrHRZg8e+oPjZX9Gerp2dn7DEvXjh8VTOHDmDTINU4UFP+uMSW1WneFaZE
	RcCv668tjMg6J2TgFqlLawj/vZOf2LNx9YQdxKejMfphSO7mlI8sgR/9CVIvcnNSLKC+HD0=
X-Received: by 2002:a05:600d:1a:b0:4bd:c6db:18a5 with SMTP id 5b1f17b1804b1-4bdcf80d1a5mr225359295e9.0.1798375911375;
        Sun, 27 Dec 2026 04:51:51 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm467123385e9.1.2026.12.27.04.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:51:50 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jeff King <peff@peff.net>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	"brian m. carlson" <sandals@crustytoothpaste.net>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Jiang Xin <zhiyou.jx@alibaba-inc.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Simon Richter <Simon.Richter@hogyros.de>
Subject: [PATCH v2 0/4] use size_t when parsing and checking objects
Date: Sun, 27 Dec 2026 13:51:40 +0100
Message-ID: <cover.1798375572.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1793444420.git.gitter.spiros@gmail.com>
References: <cover.1793444420.git.gitter.spiros@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is v1 rebased on current master, with the same code. Only the
commit messages changed. They are much shorter now, and no longer
mention the tree-walk changes, which are already in master.

The pack-receive series, which I held back in agreement with Patrick,
builds on this one.

There are no tests, as each case needs more than 2GiB or 4GiB of data
in memory, and most of them only fail where "long" is 32 bits. I can
add EXPENSIVE tests like the one in t1007 if reviewers want them.

Elia Pinto (4):
  object-file: use size_t in check_object_signature()
  fsck: use size_t for the size of objects to check
  object, commit, tag: use size_t when parsing object buffers
  tag, fmt-merge-msg, ref-filter: use size_t for message buffers

 commit.c              |  8 ++++----
 commit.h              |  6 +++---
 fmt-merge-msg.c       |  2 +-
 fsck.c                | 18 +++++++++---------
 fsck.h                |  6 +++---
 object-file-convert.c |  2 +-
 object-file.c         |  2 +-
 object-file.h         |  2 +-
 object.c              |  2 +-
 object.h              |  2 +-
 ref-filter.c          |  6 +++---
 tag.c                 |  4 ++--
 tag.h                 |  2 +-
 13 files changed, 31 insertions(+), 31 deletions(-)

Range-diff against v1:
1:  1f1d1dab56 ! 1:  21ec1983fb object-file: use size_t in check_object_signature()
    @@ Commit message
         object-file: use size_t in check_object_signature()
     
         check_object_signature() takes the object size as an "unsigned long",
    -    while its callers pass a size_t from odb_read_object(), and the internal
    -    function it calls, hash_object_file(), already accepts a size_t. So the
    -    size is narrowed only here, and specifically on Windows where "long"
    -    is 32 bits wide.
    +    although its callers have a size_t from odb_read_object(), and
    +    hash_object_file() already takes a size_t. Where "long" is 32 bits but
    +    size_t is 64, as on Windows, an object of 4GiB or more is hashed only
    +    up to the truncated size, so a valid object looks corrupt to
    +    parse_object() and to commands like fsck and index-pack.
     
    -    On platforms with 32-bit longs, hashing an object of 4GiB or more
    -    truncates the size, causing it to hash only a prefix. This mismatch
    -    results in valid objects being incorrectly flagged as corrupt by
    -    callers like parse_object() or git fsck.
    +    Use size_t, as the callers already do.
     
    -    Use size_t for the size parameter, matching what callers
    -    already provide.
    -
    -    Triggering this requires processing 4GiB or more of input on a platform
    -    where "long" is 32 bits, so no test is added.
    +    No test, as it would need an object of more than 4GiB in memory, and
    +    it would only fail where "long" is 32 bits.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
2:  7551e796e7 ! 2:  05d878c333 fsck: use size_t for the size of objects to check
    @@ Metadata
      ## Commit message ##
         fsck: use size_t for the size of objects to check
     
    -    fsck functions such as fsck_object() and fsck_buffer() take the object
    -    size as an "unsigned long", while some callers pass a size_t. On
    -    platforms where "long" is 32 bits, this truncates the size for objects
    -    of 4GiB or more.
    +    fsck_object(), fsck_buffer() and the helpers below them take the
    +    object size as an "unsigned long", while some callers have a size_t.
    +    Where "long" is 32 bits but size_t is 64, fsck then checks only a
    +    prefix of an object of 4GiB or more, for example of a .gitmodules
    +    blob.
     
    -    When checking large objects on those platforms, fsck inspects only a
    -    prefix of the buffer.
    +    Use size_t throughout, including the loop index in verify_headers().
    +    index-pack and unpack-objects still pass an "unsigned long" to
    +    fsck_object(). They are fixed in a separate series that builds on
    +    this one.
     
    -    Use size_t for the size parameter across the fsck functions and internal
    -    helpers, including the loop index in verify_headers().
    -
    -    Some callers and pack verification paths still pass "unsigned long" to
    -    fsck_object(), and fsck_tree() passes the size to tree-walk routines;
    -    those will be updated separately.
    -
    -    Triggering this requires processing 4GiB or more of input on a platform
    -    where "long" is 32 bits, so no test is added.
    +    No test, as it would need an object of more than 4GiB in memory, and
    +    it would only fail where "long" is 32 bits.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
3:  745c6d04d3 ! 3:  6ba5106c09 object, commit, tag: use size_t when parsing object buffers
    @@ Metadata
      ## Commit message ##
         object, commit, tag: use size_t when parsing object buffers
     
    -    Functions like parse_object_buffer(), parse_commit_buffer(),
    -    parse_tag_buffer(), and decode_tree_entry_raw() take the buffer size as
    -    an "unsigned long", while callers pass a size_t. On platforms where
    -    "long" is 32 bits, this truncates the size for objects of 4GiB or more.
    +    The functions that parse object, commit and tag buffers take the size
    +    as an "unsigned long", while their callers have a size_t. Where "long"
    +    is 32 bits but size_t is 64, only a prefix of an object of 4GiB or
    +    more gets parsed, so for example the signature at the end of a large
    +    tag is missed.
     
    -    When parsing large objects on those platforms, only a prefix of the
    -    buffer is parsed. For example, a signature placed at the end of a large
    -    tag can be missed.
    +    Use size_t for them. set_commit_buffer() is the exception. The commit
    +    buffer slab still stores an "unsigned long", because accessors like
    +    repo_get_commit_buffer() hand the size out through an
    +    "unsigned long *". So set_commit_buffer() narrows the size with
    +    cast_size_t_to_ulong(), which dies on such an object instead of
    +    caching a truncated size, as repo_get_commit_buffer() already does.
     
    -    Use size_t for the size parameter across these parsing functions. For
    -    set_commit_buffer(), the commit cache slab still stores "unsigned long"
    -    sizes due to accessors like repo_get_commit_buffer() handing out the
    -    size through an "unsigned long *" output parameter. Therefore,
    -    set_commit_buffer() narrows the size with cast_size_t_to_ulong(), dying
    -    on objects of 4GiB or more on 32-bit long platforms instead of caching a
    -    truncated size, mirroring the behavior already implemented in
    -    repo_get_commit_buffer().
    -
    -    parse_tree_buffer() is changed separately.
    -
    -    Triggering this requires processing 4GiB or more of input on a platform
    -    where "long" is 32 bits, so no test is added.
    +    No test, as it would need an object of more than 4GiB in memory, and
    +    it would only fail where "long" is 32 bits.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     
4:  7008380756 ! 4:  c37cad5263 tag, fmt-merge-msg, ref-filter: use size_t for message buffers
    @@ Metadata
      ## Commit message ##
         tag, fmt-merge-msg, ref-filter: use size_t for message buffers
     
    -    Functions like run_gpg_verify(), fmt_tag_signature(), copy_subject(),
    -    and append_lines() take the length of a tag or message as an "unsigned
    -    long", while callers pass a size_t. On platforms where "long" is 32
    -    bits, this truncates the length for objects of 4GiB or more.
    +    The helpers that handle tag and message buffers in tag.c,
    +    fmt-merge-msg.c and ref-filter.c take the length as an "unsigned
    +    long", while their callers have a size_t. Where "long" is 32 bits but
    +    size_t is 64, "git tag -v" then looks at only a prefix of a tag of
    +    4GiB or more, and misses the signature at its end.
     
    -    When handling large tags or messages on those platforms, "git tag -v"
    -    inspects only a prefix and fails to find the signature placed at the end
    -    of the tag. Additionally, in copy_subject(), the loop index is an "int",
    -    causing an overflow on subjects of 2GiB or more across all platforms.
    +    copy_subject() in ref-filter.c also uses an "int" as its loop index,
    +    which overflows on a subject of more than 2GiB on every platform.
     
    -    Use size_t for the length parameters and the loop index.
    +    Use size_t for the lengths and for that index.
     
    -    Triggering this requires processing 2GiB or 4GiB or more of input, so no
    -    test is added.
    +    No test, as it would need a subject of more than 2GiB, or an object
    +    of more than 4GiB, in memory.
     
         Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
     

base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
-- 
2.53.0

