Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332706;
	b=5SL1WUF4uymIjoxPGY62lqC7NnL3yzlL74iLaFtB5rpnwkA/fI0JQc5w1efaIYSS58mP
	 4GZ8MlIPbrpccBtVMlCPsc93ARQmDqW+v4vLnCYaA6a5b3+2y+8L/MwXs2/O0zosZ06do
	 DRGP6GeBh5al2rFF9pNvqDTdwQkrlC8Dax2VRAlyo5wGaO3rMB0blJXWtIfF09Sl8VAtq
	 eQ8Xz8M1ORqbXepRLVu4iZMlwMzNm5rLe5k+6TpkozCP4WmOQ0YFmlaePphYQo8lQ3ofZ
	 W1KGV4HmmhLTkm3blSRlKBXyNEID58mJLs8Enb4y10SrlHGTwFJKG6pGFw+gEPxKb1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332706;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ffu9VInFN+JU+mKfalZN+vb2PwJLL+wAFijEy6n8n1A=;
	b=J8WUgM15EbRb8XYF6RBm9ZW37RIa+5y79CV49wyQVVKzWgAn8nC5zbSch0ZLtafUdHD3
	 Yux2RMlX/0tzpCexgtYem44zpluUG9xKwHipFulzCBFJHgix8dw9OkpYfCJAm0rLEJoA5
	 D6wRpaeEJGAsUY1CebwRqno8EiSvhKy8RI6PHaVqb2JnMAbjbbtTSLiDExhPpwMcaF3pH
	 MEh8XObLd4EqYLUGYFqm0AMgVnMwgaWp4ZBvisen2VQlbZrmflwOiMqSdo5YF36a1cHFW
	 Ir2H04jbJVSBoeLfuMUpOXVaiKcUwrjf2mc6Ba7VV22f3Ynkykd/UtduFtoKZ0VdnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=K1z9cbtg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RgGxJABP;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84799606A321
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84799606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=K1z9cbtg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RgGxJABP
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id C0938EC01BF
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:05:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 06:05:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332704;
	 x=1797419104; bh=ffu9VInFN+JU+mKfalZN+vb2PwJLL+wAFijEy6n8n1A=; b=
	K1z9cbtgLQ3tL5Ud+TRngQ1pIzB06DXocNlWG9KNs87wNyN3JyPimbrmw/bu8JAo
	mYvbCVGqWpYlpKOggoToJ04Toc6h9LiBV2EhJSamdJpuUKZ89oLqMqnhI7r8IhIR
	2yDl+wpPQLQNTeAlUFEj/kxBvGiDSR3anIv4dFYsuhOX1p/PWTt3VzMObeqyHiTe
	2ha7VI0HQ2ftnVZRir5NTxx6ksvWYtYdxbKwWbHbvbEW/eeTIGCKBnEo1sJTZZcY
	8dnptMO+vF7VermI75mNBvlEh7onUsLKGsIkqPWg0uPAMyiha/fjuYB9yUeKTDXQ
	z/9RkmU3/3MyRZmNsimTsw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332704; x=
	1797419104; bh=ffu9VInFN+JU+mKfalZN+vb2PwJLL+wAFijEy6n8n1A=; b=R
	gGxJABPBgqu2y+ks6grYlFXvHT9NSB1G8hS/IOt9zQRUHm7vSCJF943T8t5UHe9I
	xwuKNHk2vHi1SOSBJBxKDbKD0CmeuwWcmx9gEfzhMv07h2dRH+Li6bjpDrmH4MQq
	c6ldlAmfxU0UC6loV+rTf/tSISFRVf4arU4jaOtJ0dCH6FYs2q6n1yrdTkD2RReq
	mxlup0I1lKauKLC59CRcBW9siT9H+Y8JCrCvSa2h7c2X8e2htV9ZQB1JJIfwxYfc
	Zs6e1cVSlz+ZDS02T6z5TeHukMFNMDcB2M3A0PNIOpdV7upRvgS0gdYUV5BRMe5t
	WEpPMhO79KcKw0lVJfuCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332704; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:m36pNGOC/RXdgLeEmDlyT9DvTRvovovZp3X5LDhM/0su7Q4
	G6OLBX5O+JWwBumiK+DpGWhe8/ySH3lB1UdqBa2G9ejRtUQFDNb7c+rJx0rzyQgl
	DknPiWwKqhf7e5jFTzcOXwLPiffq6NA6EnJ+WtDEXIPPlcAOy6/GXIemllIteUhM
	cPDSlyih4OgDuxO167978qbbc3x2IEs1cwR3ZwdnjQXZgzAknJSAZZ+YJJxFsL3p
	oyjfClhjtUABPA5PX6AIt9qhKBQZ1yijG7brPjkTW2lRaFpGYbDMx+ll61UKdmpE
	qpowai9JmjGixvIYFNV05k34cHSrUuXCqEJLuYg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Nv9kgG02XGQ7sXGlNfTGQHrzAKFqU4d9XzXtPPsG95Y=:J0vhSZpmieMibEeKhqq0V/KJIDUQb04dlAgu/7ifV3Y=;
X-ME-Sender: <xms:4B4ha0tC3r1tUlegnsZcrL6D8CIqDtABzlF-5xoWVbB15o6Q29QOYg>
    <xme:4B4ha3c76YYAhesUUN-hwMYxssAWAMRSUeV93bsxfoDfaB2PlLEyN54X73X938e7D
    RksdGRt1ozOC6lOiQQ9pACB_Pm5mw3I2Ebe7c6p5JOxmKhczNvMw_0>
X-ME-Received: <xmr:4B4ha9YxuDQ3SwrSaYWPIa0DPi0LPsnFtcE76npkC8f8CujqyZRlQG9yX7-7oc_JfgIyvA>
X-ME-Proxy-Cause: dmFkZTEF5jJwn0C6jQ7Xjhcnfdd2OIDH8I07jIosTv6dPid1dXW7vTdAaW5PeTbgf7QbRN
    omrNYipuz2L1IOMnC4FcghRYowj7DntK0Y0jG8vHTL9tWtgOsGxYWpD5LaD2TfWpV4TbV+
    yjnqTfuyYIrPSiCyq8Gkk/pEPLPxSkeQF8YjeRNvc8g13kIIegJAzZm2hLCrBmzZ1Vy2Rj
    Rj9fsQuiRlxTEfexaKQICgzyhywlcD5+G4nMY6bCScDqKmHzzaqCT0nrec6t7x8+XTGIAY
    5V4L6s3C09HeyVujVREp0J2whvm7VYDhFiqktm57beWGRVALuk0TnLMQL/kf6iAdBn/3Mx
    9xxATxQonjrfFp+HsLzJUqGdtIrq71wezWMRroa8NebcHknz3OoYQPbaZIsecELyPbnuvA
    nCRU43p5KrzyQ+l/D8zu8/Y3bmPbLBcNlfAZoCPfY6155w9MfqJ58abNkh2pqnLmMJMPHg
    47631uI/7G+ToTF9yXeqZD9o+Zio2qoV/MkcxQnwla3KrtQcjbO3wW2IRqHNUNX9OGzi1l
    wV4wl7RCczrs0hu3ABO+yCgK7BwQT+IZ4U6MjZ9ohBjuzFA535HlkkbRvDTbNMhTKxjbfq
    K5x2yFAkCJwmwic+867YdtIkod0p/DBSYxQOFPZ+6W4kYBUHsxYfK/KdVdcQ
X-ME-Proxy: <xmx:4B4hayXFVZyeyTkslly130lsGl1tt7EBRfFosGEJj2sXbpxv9LYupg>
    <xmx:4B4ha3ishl1LFd_xNgfpeQXZph8KnQDWlW3MsgDGuQP1hnr-RApEMQ>
    <xmx:4B4ha4Uqg30FDfEZRAyXfKGxjsgzpPAVBMM2z5VBDbep-0RSeiyMoA>
    <xmx:4B4ha2NLPa3xWDkuxVJ4_IdRPwOVFjlr4yq1B8bfB_tK7CB6dHDPBA>
    <xmx:4B4hawFS8T1MxcREJfKh0Nz5-XWQub7GcnuJ0scagrirMRjZU-TCrlMZ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:05:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 7fec405c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:05:03 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Tue, 15 Dec 2026 12:04:40 +0100
Subject: [PATCH v2 4/9] builtin/objects: introduce command to pack objects
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-pks-objects-builtin-v2-4-c5b31a759bc2@pks.im>
References: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
In-Reply-To: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
X-Mailer: b4 0.15.2

Regardless of whether or not an object database backend uses packfiles
itself on the storage layer, it still needs to have the ability to pack
objects because we use those on the transport layer.

Our current solution towards generating such packfiles is the old and
venerable git-pack-objects(1) command. Unfortunately, that command has a
ton of options that are highly specific to the "files" backend. This is
mostly because git-pack-objects(1) is also used for git-repack(1), so it
has options to write cruft packs, honor kept packs, only include loose
objects, explode unreachable objects into loose objects and other stuff.
But none of those options matter at all for the transport layer, they
only exist so that we can perform maintenance for the "files" backend.

Now we could of course try to partition options in git-pack-objects(1)
into those that work with generic backends and those that don't. The
result would thus be that we simply error out in case we see an option
that is not supported. But it wouldn't exactly result in a nice user
experience when roughly half of the options don't work at all in a
specific repository.

Instead, implement a new `git objects pack` subcommand. In contrast to
git-pack-objects(1), it only supports generic options that are relevant
to the transport layer. Other than that the command works mostly the
same: the user feeds a list of objects and boundaries via stdin, and we
then generate a pack containing all of the interesting objects while
excluding the uninteresting ones.

The only other major difference is that instead of recognizing "--not"
to toggle between interesting and uninteresting objects, we accept a "^"
prefix that marks any given object as uninteresting. The input is thus
stateless, which is overall easier to reason about.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Documentation/git-objects.adoc |  79 ++++++++++++-
 builtin/objects.c              | 189 +++++++++++++++++++++++++++++-
 t/meson.build                  |   1 +
 t/t5380-objects-pack.sh        | 254 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 513 insertions(+), 10 deletions(-)

diff --git a/Documentation/git-objects.adoc b/Documentation/git-objects.adoc
index 23422b5bd24..9c1a71ad51e 100644
--- a/Documentation/git-objects.adoc
+++ b/Documentation/git-objects.adoc
@@ -5,11 +5,12 @@ NAME
 ----
 git-objects - Low-level access to objects
 
-
 SYNOPSIS
 --------
 [synopsis]
-git objects
+git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
+		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
+		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
 
 DESCRIPTION
 -----------
@@ -19,12 +20,82 @@ This command provides low-level access to objects.
 COMMANDS
 --------
 
-No commands are supported yet.
+`pack`::
+	Generate a packfile from the object database and write it to the
+	standard output stream. The boundary of the object graph that shall be
+	packed is read from the standard input stream, terminated by
+	end-of-file. Each line must be one of the following:
++
+--
+`<rev>`;;
+	A revision that denotes a tip of the object graph. Objects reachable
+	from any of the tips will be part of the generated packfile.
+`^<rev>`;;
+	A revision that denotes an edge of the object graph. Objects reachable
+	from any of these revisions are expected to already be available to
+	whoever consumes the pack and will thus not be packed.
+--
++
+With `--no-walk`, each line instead names a single object that shall be packed.
+It is not valid to specify any edges in this case.
 
 OPTIONS
 -------
 
-No options are supported yet.
+The following options are understood by the `pack` subcommand:
+
+`--progress[=(none|standard|verbose)]`::
+	Specify how progress is reported on the standard error stream. With
+	`none`, no progress is reported at all. With `standard`, progress is
+	reported while computing the packfile, but not while writing it. With
+	`verbose`, progress is also reported while writing the packfile. If
+	the option is given without a value, `standard` is implied. Defaults
+	to `standard`.
+
+`--include-tag`::
+	Include unasked-for annotated tags if the object they reference was
+	included in the resulting packfile. This can be useful to send new tags
+	to native Git clients.
+
+`--shallow`::
+	Optimize a pack that will be provided to a client with a shallow
+	repository. This option, combined with --thin, can result in a smaller
+	pack at the cost of speed.
+
+`--shallow-boundary=<object-id>`::
+	Denotes the shallow boundary that shall be used when computing object
+	reachability. When given, any shallow information of the repository
+	itself is ignored in favor of these objects. Can be given multiple
+	times. Pass `--no-shallow-boundary` to reset the list of boundaries.
+
+`--thin`::
+	Create a "thin" pack by omitting the common objects between a sender
+	and a receiver in order to reduce network transfer.
++
+Note: A thin pack violates the packed archive format by omitting required
+objects and is thus unusable by Git without making it self-contained. Use `git
+index-pack --fix-thin` (see linkgit:git-index-pack[1]) to restore the
+self-contained property.
+
+`--delta-base-offset`::
+	A packed archive can express the base object of a delta as either an
+	object name or as an offset in the stream, but ancient versions of Git
+	don't understand the latter. By default, 'git objects pack' only uses
+	the former format for better compatibility. This option allows the
+	command to use the latter format for compactness. Depending on the
+	average delta chain length, this option typically shrinks the resulting
+	packfile by 3-5 per-cent.
+
+`--filter=<filter-spec>`::
+	Omits certain objects (usually blobs) from the resulting packfile. See
+	linkgit:git-rev-list[1] for valid `<filter-spec>` forms.
+
+`--walk`::
+`--no-walk`::
+	Whether to perform an object walk. With `--walk`, all objects reachable
+	from the given revisions are packed. Otherwise, the generated packfile
+	contains exactly those objects that the given revisions resolve to.
+	Defaults to `--walk`.
 
 GIT
 ---
diff --git a/builtin/objects.c b/builtin/objects.c
index 2af0f65dacc..9fde7b808f2 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -1,22 +1,199 @@
 #include "builtin.h"
+#include "environment.h"
+#include "gettext.h"
+#include "hex.h"
+#include "list-objects-filter-options.h"
+#include "object-name.h"
+#include "odb.h"
+#include "oid-array.h"
 #include "parse-options.h"
+#include "replace-object.h"
+#include "strbuf.h"
+
+#define OBJECTS_PACK_USAGE \
+	N_("git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]\n" \
+	   "                 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]\n" \
+	   "                 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>")
+
+static void read_pack_boundaries(struct repository *repo,
+				 struct odb_generate_pack_options *opts)
+{
+	struct repo_config_values *cfg = repo_config_values(repo);
+	struct strbuf line = STRBUF_INIT;
+	int save_warning;
+
+	save_warning = cfg->warn_on_object_refname_ambiguity;
+	cfg->warn_on_object_refname_ambiguity = 0;
+
+	while (strbuf_getline(&line, stdin) != EOF) {
+		struct oid_array *array;
+		struct object_id oid;
+		const char *p;
+
+		if (skip_prefix(line.buf, "^", &p)) {
+			if (opts->flags & ODB_GENERATE_PACK_NO_WALK)
+				die(_("cannot exclude revision '%s' with '%s'"),
+				    line.buf, "--no-walk");
+			array = &opts->haves;
+		} else {
+			array = &opts->wants;
+			p = line.buf;
+		}
+
+		if (repo_get_oid(repo, p, &oid))
+			die(_("bad revision '%s'"), line.buf);
+		oid_array_append(array, &oid);
+	}
+
+	cfg->warn_on_object_refname_ambiguity = save_warning;
+	strbuf_release(&line);
+}
+
+struct cmd_objects_pack_data {
+	struct repository *repo;
+	struct odb_generate_pack_options *opts;
+};
+
+static int parse_progress_option(const struct option *opt, const char *value, int unset)
+{
+	struct cmd_objects_pack_data *data = opt->value;
+
+	if (unset)
+		data->opts->progress = ODB_GENERATE_PACK_PROGRESS_NONE;
+	else if (!value)
+		data->opts->progress = ODB_GENERATE_PACK_PROGRESS_STANDARD;
+	else if (!strcmp(value, "none"))
+		data->opts->progress = ODB_GENERATE_PACK_PROGRESS_NONE;
+	else if (!strcmp(value, "standard"))
+		data->opts->progress = ODB_GENERATE_PACK_PROGRESS_STANDARD;
+	else if (!strcmp(value, "verbose"))
+		data->opts->progress = ODB_GENERATE_PACK_PROGRESS_VERBOSE;
+	else
+		return error(_("invalid value for '%s': '%s'"), "--progress", value);
+
+	return 0;
+}
+
+static int parse_shallow_boundary(const struct option *opt, const char *value, int unset)
+{
+	struct cmd_objects_pack_data *data = opt->value;
+
+	if (unset) {
+		oid_array_clear(&data->opts->shallows);
+	} else {
+		struct object_id oid;
+		const char *end;
+
+		if (parse_oid_hex_algop(value, &oid, &end, data->repo->hash_algo) || *end)
+			return error(_("not an object name: '%s'"), value);
+		oid_array_append(&data->opts->shallows, &oid);
+	}
+
+	return 0;
+}
+
+static int cmd_objects_pack(int argc,
+			    const char **argv,
+			    const char *prefix,
+			    struct repository *repo)
+{
+	const char * const objects_pack_usage[] = {
+		OBJECTS_PACK_USAGE,
+		NULL,
+	};
+	struct odb_generate_pack_options pack_opts = {
+		.wants = OID_ARRAY_INIT,
+		.haves = OID_ARRAY_INIT,
+		.shallows = OID_ARRAY_INIT,
+		.progress = ODB_GENERATE_PACK_PROGRESS_STANDARD,
+	};
+	struct list_objects_filter_options filter_options = LIST_OBJECTS_FILTER_INIT;
+	struct cmd_objects_pack_data data = {
+		.repo = repo,
+		.opts = &pack_opts,
+	};
+	struct option opts[] = {
+		OPT_CALLBACK_F(0, "progress", &data, N_("verbosity"),
+			       N_("whether progress should be reported"),
+			       PARSE_OPT_OPTARG, parse_progress_option),
+		OPT_BIT(0, "include-tag", &pack_opts.flags,
+			N_("include tag objects that refer to objects to be packed"),
+			ODB_GENERATE_PACK_INCLUDE_TAG),
+		OPT_BIT(0, "shallow", &pack_opts.flags,
+			N_("create packs suitable for shallow fetches"), ODB_GENERATE_PACK_SHALLOW),
+		OPT_CALLBACK(0, "shallow-boundary", &data, N_("object-id"),
+			     N_("cut off history of the pack at the given shallow boundaries"),
+			     parse_shallow_boundary),
+		OPT_BIT(0, "thin", &pack_opts.flags,
+			N_("create thin packs"), ODB_GENERATE_PACK_THIN),
+		OPT_BIT(0, "delta-base-offset", &pack_opts.flags,
+			N_("use OFS_DELTA objects"), ODB_GENERATE_PACK_OFS_DELTA),
+		OPT_PARSE_LIST_OBJECTS_FILTER(&filter_options),
+		OPT_BIT(0, "no-walk", &pack_opts.flags,
+			N_("do not include objects reachable from specified objects"),
+			ODB_GENERATE_PACK_NO_WALK),
+		OPT_END(),
+	};
+	struct odb_pack_generator *generator = NULL;
+	int ret;
+
+	argc = parse_options(argc, argv, prefix, opts, objects_pack_usage, 0);
+	if (argc)
+		usage(_("command does not accept positional parameters"));
+
+	if (pack_opts.flags & ODB_GENERATE_PACK_NO_WALK) {
+		die_for_incompatible_opt2(1, "--no-walk",
+					  pack_opts.flags & ODB_GENERATE_PACK_THIN,
+					  "--thin");
+		die_for_incompatible_opt2(1, "--no-walk",
+					  pack_opts.flags & ODB_GENERATE_PACK_SHALLOW,
+					  "--shallow");
+		die_for_incompatible_opt2(1, "--no-walk",
+					  pack_opts.shallows.nr,
+					  "--shallow-boundary");
+		die_for_incompatible_opt2(1, "--no-walk",
+					  filter_options.choice,
+					  "--filter");
+	}
+
+	if (filter_options.choice)
+		pack_opts.filter_spec = expand_list_objects_filter_spec(&filter_options);
+
+	disable_replace_refs();
+
+	read_pack_boundaries(repo, &pack_opts);
+
+	ret = odb_generate_pack(repo->objects, &generator, &pack_opts);
+	if (ret < 0)
+		goto out;
+
+	ret = odb_pack_generator_finish(generator);
+	if (ret < 0)
+		goto out;
+
+	ret = 0;
+
+out:
+	odb_generate_pack_options_release(&pack_opts);
+	list_objects_filter_release(&filter_options);
+	return ret;
+}
 
 int cmd_objects(int argc,
 		const char **argv,
 		const char *prefix,
-		struct repository *repo UNUSED)
+		struct repository *repo)
 {
 	const char * const objects_usage[] = {
-		N_("git objects"),
+		OBJECTS_PACK_USAGE,
 		NULL,
 	};
+	parse_opt_subcommand_fn *fn = NULL;
 	struct option opts[] = {
+		OPT_SUBCOMMAND("pack", &fn, cmd_objects_pack),
 		OPT_END(),
 	};
 
 	argc = parse_options(argc, argv, prefix, opts, objects_usage, 0);
-	if (argc)
-		usage(_("too many arguments"));
-
-	return 0;
+	return fn(argc, argv, prefix, repo);
 }
diff --git a/t/meson.build b/t/meson.build
index 1cf1d95f70b..7e270f8457c 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -647,6 +647,7 @@ integration_tests = [
   't5334-incremental-multi-pack-index.sh',
   't5335-compact-multi-pack-index.sh',
   't5351-unpack-large-objects.sh',
+  't5380-objects-pack.sh',
   't5400-send-pack.sh',
   't5401-update-hooks.sh',
   't5402-post-merge-hook.sh',
diff --git a/t/t5380-objects-pack.sh b/t/t5380-objects-pack.sh
new file mode 100755
index 00000000000..ae43ae57c23
--- /dev/null
+++ b/t/t5380-objects-pack.sh
@@ -0,0 +1,254 @@
+#!/bin/sh
+
+test_description='git objects pack'
+
+. ./test-lib.sh
+
+packed_objects () {
+	git show-index <"$1" >tmp-object-list &&
+	cut -d' ' -f2 tmp-object-list | sort &&
+	rm tmp-object-list
+}
+
+test_expect_success 'setup' '
+	test_commit A &&
+	test_commit B &&
+	test_commit C &&
+	git tag -m annotated annotated HEAD
+'
+
+test_expect_success 'unknown option on stdin causes an error' '
+	test_must_fail git objects pack >/dev/null 2>err <<-\EOF &&
+	--frotz
+	EOF
+	test_grep "bad revision .--frotz." err
+'
+
+test_expect_success 'invalid revision causes an error' '
+	test_must_fail git objects pack >/dev/null 2>err <<-\EOF &&
+	does-not-exist
+	EOF
+	test_grep "bad revision .does-not-exist." err
+'
+
+test_expect_success 'invalid shallow object ID causes an error' '
+	test_must_fail git objects pack --shallow-boundary=garbage >/dev/null 2>err </dev/null &&
+	test_grep "not an object name: .garbage." err
+'
+
+test_expect_success 'pack with wants' '
+	git rev-list --objects --no-object-names HEAD >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack >wants.pack <<-\EOF &&
+	HEAD
+	EOF
+	git index-pack wants.pack &&
+	packed_objects wants.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'pack with haves' '
+	git rev-list --objects --no-object-names HEAD ^HEAD~2 >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack >haves.pack <<-\EOF &&
+	HEAD
+	^HEAD~2
+	EOF
+	git index-pack haves.pack &&
+	packed_objects haves.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'revisions are accepted in multiple formats' '
+	git rev-list --objects --no-object-names HEAD ^HEAD~2 >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack >formats.pack <<-EOF &&
+	$(git symbolic-ref HEAD)
+	^$(git rev-parse HEAD~2)
+	EOF
+	git index-pack formats.pack &&
+	packed_objects formats.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'shallow boundary limits the object walk' '
+	tree=$(git rev-parse "HEAD^{tree}") &&
+	{
+		git rev-parse HEAD &&
+		git rev-list --objects --no-object-names "$tree"
+	} | sort >expect &&
+
+	git objects pack --shallow --shallow-boundary=$(git rev-parse HEAD) >shallow.pack <<-\EOF &&
+	HEAD
+	EOF
+	git index-pack shallow.pack &&
+	packed_objects shallow.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'thin packs can be generated' '
+	git objects pack --thin >thin.pack <<-\EOF &&
+	HEAD
+	^HEAD~1
+	EOF
+	git index-pack --fix-thin --stdin <thin.pack
+'
+
+test_expect_success '--include-tag packs annotated tags' '
+	{
+		git rev-parse annotated &&
+		git rev-list --objects --no-object-names HEAD
+	} | sort >expect &&
+
+	git objects pack --include-tag >tag.pack <<-\EOF &&
+	HEAD
+	EOF
+	git index-pack tag.pack &&
+	packed_objects tag.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--filter=blob:none omits blobs' '
+	git rev-list --objects --no-object-names --filter=blob:none HEAD >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack --filter=blob:none >filter.pack <<-\EOF &&
+	HEAD
+	EOF
+	git index-pack filter.pack &&
+	packed_objects filter.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--filter with abbreviated blob limit is expanded' '
+	test_seq 1 400 >large.file &&
+	git add large.file &&
+	git commit -m "large file" &&
+
+	git rev-list --objects --no-object-names --filter=blob:limit=1k HEAD >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack --filter=blob:limit=1k >limit.pack <<-\EOF &&
+	HEAD
+	EOF
+	git index-pack limit.pack &&
+	packed_objects limit.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-filter cancels a previously-given filter' '
+	git rev-list --objects --no-object-names HEAD >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack --filter=blob:none --no-filter >nofilter.pack <<-\EOF &&
+	HEAD
+	EOF
+	git index-pack nofilter.pack &&
+	packed_objects nofilter.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'invalid filter spec causes an error' '
+	test_must_fail git objects pack --filter=frotz >/dev/null 2>err </dev/null &&
+	test_grep "invalid filter-spec .frotz." err
+'
+
+test_expect_success 'progress can be disabled' '
+	git objects pack >/dev/null 2>err <<-\EOF &&
+	HEAD
+	EOF
+	test_grep "Enumerating objects" err &&
+
+	git objects pack --progress=none >/dev/null 2>err <<-\EOF &&
+	HEAD
+	EOF
+	test_must_be_empty err
+'
+
+test_expect_success '--no-walk packs only the given commit' '
+	git rev-parse HEAD >expect &&
+
+	git objects pack --no-walk >no-walk-commit.pack <<-\EOF &&
+	HEAD
+	EOF
+	git index-pack no-walk-commit.pack &&
+	packed_objects no-walk-commit.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-walk does not peel annotated tags' '
+	git rev-parse annotated >expect &&
+
+	git objects pack --no-walk >no-walk-tag.pack <<-\EOF &&
+	annotated
+	EOF
+	git index-pack no-walk-tag.pack &&
+	packed_objects no-walk-tag.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-walk packs multiple objects' '
+	git rev-parse HEAD HEAD~ "HEAD^{tree}" HEAD:A.t >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack --no-walk >no-walk-multiple.pack <<-EOF &&
+	HEAD
+	$(git rev-parse HEAD~)
+	HEAD^{tree}
+	HEAD:A.t
+	EOF
+	git index-pack no-walk-multiple.pack &&
+	packed_objects no-walk-multiple.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-walk with duplicate objects' '
+	git rev-parse HEAD >expect &&
+
+	git objects pack --no-walk >no-walk-duplicate.pack <<-EOF &&
+	HEAD
+	$(git symbolic-ref HEAD)
+	EOF
+	git index-pack no-walk-duplicate.pack &&
+	packed_objects no-walk-duplicate.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-walk with empty input generates an empty pack' '
+	git objects pack --no-walk >no-walk-empty.pack </dev/null &&
+	git index-pack no-walk-empty.pack &&
+	packed_objects no-walk-empty.idx >actual &&
+	test_must_be_empty actual
+'
+
+test_expect_success '--no-walk with --include-tag' '
+	git rev-parse annotated C >expect.raw &&
+	sort <expect.raw >expect &&
+
+	git objects pack --no-walk --include-tag >no-walk-include-tag.pack <<-EOF &&
+	C
+	EOF
+	git index-pack no-walk-include-tag.pack &&
+	packed_objects no-walk-include-tag.idx >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success '--no-walk rejects excluded revisions' '
+	test_must_fail git objects pack --no-walk >/dev/null 2>err <<-EOF &&
+	HEAD
+	^HEAD~
+	EOF
+	test_grep "cannot exclude revision" err
+'
+
+test_expect_success '--no-walk with missing object fails' '
+	test_must_fail git objects pack --no-walk >/dev/null 2>err <<-EOF &&
+	$(test_oid deadbeef)
+	EOF
+	test_grep "unable to read $(test_oid deadbeef)" err
+'
+
+test_done

-- 
2.98.0.rc2.307.g244b56dba8.dirty

