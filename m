Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857415;
	b=JfaIaB9tCdqrrEmMQEh1exinKjY1+NlK3wrim+FPrsnVSCME5wT3H0EYf335ADhBW+SP
	 f0eq82n1srAABz0LWu5779EdFW9sMqnAN3S1pZyvbPXuioUkVQ57CoVs4QjrX0r7JM9Ye
	 wSoekjDtXhYgQxxeQ9U7xKepTBr5kaT8Hkzgcs4BN3SoSNT5zLGDHYAA9vZvyNGmpWrxI
	 XOPpUkHHyVRng5oNI8KbKDG6ACDaI0YIWVtR7v5whuBsi905MzE+RPdjJ6PD/0p1zVKwD
	 VUngeyvf31ga0pev+FAlERnbXjqX0TwAR7A1/ltVPfDFCgtK1SEMhNJ2HI15Qk4rX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857415;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=pkrCIkY2N/8bcKkp3vpcGgf/8Zw1xmIc7a8XpnmB9NY=;
	b=pMIQUhhFQD8eqt+hcZJfuO640Y+UBz4BnPu7JAI0nHO247jsmSUPYV0hjLjAxfTnoYOG
	 fBdfNiC6pwjNpGSdua0wZFYmvvCpvCrRWrtJwtdoOPqjqwLIUs3dci/caThmBCr0CSx4p
	 DGdb1/F/azQuWveDZJkuEABg3ZwrsZZxsf4ZfLhTS3drXh8udrqDXQjxG0TWLSAW0ZX+V
	 gmuEs6Ptq5sx/JIu/t2wNmWwywCkoJkS4OwRj+NnpCbE1MtVUijHnC+0Kyb5uSdnp5Ow0
	 ingSnpRemwrojZ8ZWgk2CQNliLW4SQ0p/QEZGlvBeZmKGWEPaM2fxkMltJKVsVdXXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="PGjH/hyN";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b9NFSxIW;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5D6606A335
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5D6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=PGjH/hyN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b9NFSxIW
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id C8DF11D00151
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 07:50:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857413;
	 x=1797943813; bh=pkrCIkY2N/8bcKkp3vpcGgf/8Zw1xmIc7a8XpnmB9NY=; b=
	PGjH/hyNLwZPev2Cfzge8safm+zmC+3gcvXnEepolgAVlsPRoOj+Ygv3KzSMnCxU
	BHUJhjKsKsrRDCTLxma56Au9/hOR+kW8gPMRU+T9DVSNE0AiGNokKMMSMfKDkxRF
	DTqYCxhX9X4O/w6pMsARuFR39byDd6vdUBnnKV24v8lYhDZ/eivyXch+0MDiQj1h
	lRFcmNmJvyyY2Pw/4MAcLj5EU4iYiSJZg2F0gjPt4FhRmG8daDA5OdzFDa2zXNMz
	bupb8d29xqdgwF/D9bWCRMxwq71wYBPWJeak+wADZVZ+uu29JyEW/SgNIdQcUGrW
	wwEHnHliGp+VVnrmzenMpQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857413; x=
	1797943813; bh=pkrCIkY2N/8bcKkp3vpcGgf/8Zw1xmIc7a8XpnmB9NY=; b=b
	9NFSxIWsaOB2QJXPm4xM4aqDPbPEk/F7llt/+aiw0D+/jdEswRaHTxSUKYnQWnG8
	4K6ueph6Z/x6WQayXrAdBZl1ZalMh+3bs0OU61zaGdD2IGKecO2oqW+eguzSZJ2x
	7/+VUL1KW4uGrldY73bhLJV6v9KF9qeo5IdImBnKPecQXFPWK3D7Ex4CcE48QiYL
	FsXT1nGR5bmXVcqcHNUnRVOB7KV5qmVUK1dDJjeFHEI0/kgLMe2eqDzW3gP2dusS
	eO+tbJAqWVglnDT4Dn0pbC1xpqmYd643tEW51SHgcd+Qrl6vUgpweMKRr54BrglO
	BSOQY/jiQyQbQv9hTjVtw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857413; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JLqGX2yZ3L6V7HVo7CiCcw7vbOMRCfJJXUMRmJPLtrxV+uX
	7EcS5dZqN6ZfTw2nLsHS6TdnqLz+K3npNBAoGZ85KYxmzU6YwZQRmqSt2FtSetZs
	yAT78T7tOcULdw1kzZpBP0bv+dUEXzDmBiDB1SUBOjD2ntjyBkd2mqk+X5x/UmfT
	M9wRq/aFgw/kfqKgWUMRn4lvJlqez1H1G4qyFIrGVmcrZfzDoYch1v3Fy/ANGuoQ
	+j4wXN/zVoB9HqvgmlQAl4i+lbTvmt2XkcfDEi8aoAfBf24m9Rqbc5WkeZi4h1dq
	ORyMgYJzPNJoXEQY7YLLOXfi0xFqbTucFwf32IQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4h/sx2xAQXilYmRAs7r9LhUFp9l7LpUm3zhKZPP5yI8=:qyEZAVy1j3BCIq/KlM4p2IKdNDKhINRFkWLBK5Bu9mU=;
X-ME-Sender: <xms:hSApa1uK031I2xLASXdws3rqbe7DcAJPf47CpixCl1q0xQSCRB946w>
    <xme:hSApa16iFckBVhAJfCOogW2drlAQ7sd1Xgl2PBBatyGTNKlx7U825wFRoHUdaya9y
    S7qkUHBr6SiRhhyV8bDm9MWt7f5EK_IQFtw_3ZNUqZUBbAB8RLo3Q>
X-ME-Received: <xmr:hSApa2KePHWQMwzhrv8l1oHc48eTStk66MsZ5OXqRRsNqKCnffmaDQ>
X-ME-Proxy-Cause: dmFkZTFszTu0NSRWJwmy3xHBRAmIcBS3jvj4YyTlLmsztw1CU+AtusfhWmhczG3Jdu4eNz
    Nf/ZuLVFaUc8DQlqw4MAHYqGQvzMVD5zLP+kOwYLLrYG/AzUtVm17QTa6gdwW0RGIoRQei
    LsJDFiR5WuCVGWlx0StS6woCTMGd7JA5wX5BSnCA+w0E70G0HZiymkY5R7pVuNepy5m1Ma
    0zitCjJQ/Svk8pjz3ZluPT62sXyn66kh3/CL8w5CCDMi+pGU0Qldb/rIL34hp39L0Cn86m
    0uQoCf92rjEc7sW9zZogGYcChhilwIIKxduU18KL3vjumUNco4qJn8SQjnd7I3HxRn3eSu
    K8197OXNlsEDFt2GTKC0IRpD2UAIDQakjuBOQxVBW/TpjPwN5n091xOOQjVePumEOjcmqt
    hJdhUmQh6m3LnvrFHETxHJq+l4bMYYK+eI9bGtzbxf/PzlcbNPmSSdcFuZarCldLPLTozN
    hTzkSX+wKbzTfrZ+xQAxB6RdVC9eAqQp4v7IO6Lie6H0rjMHqRdrZ7+QGmuFmWJQcaFwS4
    LxneoxVDmwDY8HD97DTjt/Yzo9jQCt2sri1oDrUY2s6d167wVYP6pQTH9MlephRSBgmLhS
    rswaN/vzAzKorxjced7IkZWoA92Z27EvZOeTYl2ebxRMt7kxUEQTvM0Y71IQ
X-ME-Proxy: <xmx:hSApa17_PUgtWIPCK9EAGc_tkbrsp2X2v-_Xbo4SHayyRwrXOISyUw>
    <xmx:hSApa5yq3c4dthrCYSBjC9jvwpM7PqCJLLR7gVy6X14TQ5TFe2tWYg>
    <xmx:hSApa5ZNC9Y6xIucdnqL4g7fuPJ-bfjUZwj2YClI4fFykSpCjjSubw>
    <xmx:hSApa7TWn1KPtfMokyuvvB-zXIrGbgQa2wmmmd7JSJr1ydPYDCZk3w>
    <xmx:hSApa9iwHSrVzi7zGJ3ae-N81fL_FUGpCl8cxZpWzyQZvlUVnKD0Qb4b>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:12 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e7b69645 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:12 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 21 Dec 2026 13:49:53 +0100
Subject: [PATCH v3 4/9] builtin/objects: introduce command to pack objects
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
Message-Id: <20261221-pks-objects-builtin-v3-4-756c807fd16a@pks.im>
References: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
In-Reply-To: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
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
 builtin/objects.c              | 187 +++++++++++++++++++++++++++++-
 t/meson.build                  |   1 +
 t/t5380-objects-pack.sh        | 254 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 512 insertions(+), 9 deletions(-)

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
index f919abb96f3..63cfa8e38aa 100644
--- a/builtin/objects.c
+++ b/builtin/objects.c
@@ -1,6 +1,184 @@
 #include "builtin.h"
 #include "config.h"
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
@@ -8,18 +186,17 @@ int cmd_objects(int argc,
 		struct repository *repo)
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
 
 	repo_config(repo, git_default_config, NULL);
 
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

