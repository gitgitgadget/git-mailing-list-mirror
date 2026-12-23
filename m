Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012199;
	b=0ID53YfM3d6hpo/dTkuxHVFlvF/UlORYmUaEEsFC6hjc4chaVrfQRfkzgqQz08DKEr0L
	 BTSGtcLhi64Kq2jFTCi6fmdqlsY96HFDRJgTWThqw6WBhwhZnyXcUDZTDAEjZlWUaqclM
	 oIa9pZJH6lvTBp+iIrxKv6HpUv6dC16O3QogFxahTRpo6OPe912tod1RdmrNhOFgCb+eQ
	 g1by9qF+tN/QcCxImCbFnHvoLvwHSrP4ndTERwUCSSTYvM2XEas4CrmYBq1jf2HX6XCQ3
	 z5CdrqhMpwsOcS5Ka4bbQgUX6XHhveDhCICtdoGH1lolhIG4L11qr2U8ImTdOOs86eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=D+uU8lZpp/kKzSeI6GZBFegqE9J8lsIjaH2uxF+3968=;
	b=TmN0rul9/AHRKteSPazfi6wzPJSF4UaBoAA63aaq7Rusn26tpou0VDjbtnzwZjgB1TFO
	 JI++UHEEX7prdSZ6hj3oISfIRuHTonLfcGHEOJjLfD1bz3pqCgaUoiHzvajGt9lL03TAw
	 L7u+IKuI6nvByA75WESxmRWRMTduX98OVlF0E7eXmw3wfkVaSk4pCnM+TSzp4eC876EeK
	 NHRIWwnVPqSkq1M8ILQ24Cr6cnmo1ntpxYWLITHKx6/JwyFpxX0ik4SykMURJ8+eXQUMw
	 5y3xEi3M9AaRXevbv/bb7+VHgixJCyQ23j5EbyZdADolTiIcCAEED+G8BgH7VXVvxZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om1Qj1F5;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEC3606A33C
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEC3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om1Qj1F5
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56078cd1033so21111961cf.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012198; x=1798616998; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D+uU8lZpp/kKzSeI6GZBFegqE9J8lsIjaH2uxF+3968=;
        b=om1Qj1F52szAUwVpnlOKYWuLk/FqhpueF84fx/iicREii4wL2l8Mde2iUW0eBHstMG
         fhnvbGavnxQSM053gjcJ+67VpZciWGHQ0VP8WM3BnYJlzb+0BOElGEbvfKojeK+rSdVb
         xCzQPS6ggrc0nal3nlPOjoeqO6XJm0XTMNsd+pS0aLUVhxKUaKlpgHufs4zZeuLiIF/Q
         CJjGL6la698rNfHV0EMRG3g61dsdxJQ3XZrm8lMxjQ6VAXpp2vmlpgwop/zCGkWqeitt
         kFJQhNUc+4fkkxQOm2y1joZzJi8TC6QHwuitmUWdsmcpF1hJ2ESUbQkQNyR2pzfcaq8J
         NeSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012198; x=1798616998;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+uU8lZpp/kKzSeI6GZBFegqE9J8lsIjaH2uxF+3968=;
        b=RZ6x/Dv/3jLkHOaKNA8H4p1vlLnEkI+eFJffAGFTyOpTDcUsccXOg0aGE+RnLFPp/1
         zLg8ScuSnB98Oz8gIEw2298xaSGaKc/uhBuwK29YUcf+slXe1gN3Q1MtAwkwHuvhXr9K
         MklnpKW4XIQ8Pxoq7P2/L9h/nZYnnf60fU3ov6uFV8Gzl9RQIQaXzIEnDRAVm5p5fy3T
         fTjJC2CYC+rQNTUJElKz8F3uS8cB11KJvJTzEo3avaSRPYH7EC8Yw8ovPrlvINdyltwF
         4EeiHVwemcI47kVJtO3I0GonUdt3/j+/jM8jBk9XMdEzg5jj2rn4AGgqqSAPUp0D9EyG
         b0dQ==
X-Gm-Message-State: AB4q+uFgAsK6xQmFeDtmlLBry+8InJnCoZ515faKcZdNxQdZ8lFZDdAA
	xrFFH5dkO81NdBnFKKM4IFsSnKsAHSIgOFhwHhDfkIpLMLtDpsE5Ru67yKbNhQ==
X-Gm-Gg: AZFdTZcEAG1ts4q0VRarI1JxmXiAApN7j9hx4SsYU8tu5KbecKavnvOCs+GgDOV6J02
	HOTUX3swIWmIQWyX0mZTFaT8znMoJfRNiMEC/+YTsUYkkRfiDoeQJTtrV2JHPvny5GRne13Yj/U
	EcwdYw7NsaJutXO1oArJniD0cI0m/LOwpcSq7/yg0sPI9BQEYpjRSdJN6Jndrgngr1Ee0+FUTYK
	VrOFsoecBGb47pob25IVaPpJMhQSkDURo82C0qiUJ+ygsMSbuoVE4UhvWxikxEnqp4X+R9DmnXu
	iZgrKHJEpSh7XN8sdKOSMzEFqCXCkiKm0hd+i8mKax3cQr+akYV4HrpyI7e/mcwOlWf4IuEKsem
	sBF/iHALX7qq3XB8NKu3hQAEZp1s5jllSwigI3TENT8cu0Ma03I4ThUNULTRi1/hr7rX/315jBc
	WmpDWNXQDi/8ZfnJ+Rv9QmMO2tbj5mHBqB7/VVNnORpjNrz1g7DqtedyXR2rBG3+iZhXcddrBlm
	2IhfWER6u3mkjqjvOK0exhCQk4Uaigtih45P4v6HH/iaZreCelym/2JGsevQpWit3V/gaioBl2m
	xTED6yiI9FVh66nu4znA8BsLQlKEot9yllF/bXJZZVcGvD0TKo+LJTk=
X-Received: by 2002:ac8:5f0d:0:b0:560:940b:7380 with SMTP id d75a77b69052e-560940b7c40mr68318961cf.46.1798012198250;
        Tue, 22 Dec 2026 23:49:58 -0800 (PST)
Received: from [127.0.0.1] ([57.154.235.244])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc66sm113327131cf.8.2026.12.22.23.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:49:57 -0800 (PST)
Message-Id: <1a809e65c5c7483b9ff5d9897479e901294fbec0.1798012195.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
References: <pull.2219.git.1789385483.gitgitgadget@gmail.com>
	<pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
From: "Qin ShiCheng via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 07:49:54 +0000
Subject: [PATCH v6 2/3] pack-objects: add --ignore-pack-keep-from
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Junio C Hamano <gitster@pobox.com>,
    Justin Tobler <jltobler@gmail.com>,
    qeesung <qeesung@live.com>,
    Qin ShiCheng <qeesung@live.com>

From: Qin ShiCheng <qeesung@live.com>

repack decides which packs to delete before it runs pack-objects, but
pack-objects looks for ".keep" files on its own when it opens the
packs. A ".keep" that appears in between, for example from a push or
fetch whose index-pack wrote a pack identical to an existing one, makes
pack-objects treat as kept a pack that repack is about to delete. Its
objects are then left out of the new pack, or not loosened, or not
kept as unreachable, and they are gone once repack deletes the pack.

Not all of that goes through "--honor-pack-keep": loosening objects
for "--unpack-unreachable", and collecting them for
"--keep-unreachable" and "--cruft", skip packs with a ".keep" file
regardless of it.

Let the caller name such packs. "--ignore-pack-keep-from=<file>" reads
names of local packs, one per line, given and matched as for
"--keep-pack", and treats them as if they had no ".keep" file. All of
the above go by p->pack_keep, which is read from the disk once, when a
pack is first seen, so clearing it for the named packs before anything
looks at it covers every one of them. Other packs, including any that
show up later, keep whatever their ".keep" files say.

The names come from a file because there can be more of them than fit
on a command line (on Windows, the whole command line is limited to
32767 characters), and the standard input is already taken in every
mode repack uses.

Signed-off-by: Qin ShiCheng <qeesung@live.com>
---
 Documentation/git-pack-objects.adoc | 12 ++++++++++
 builtin/pack-objects.c              | 37 +++++++++++++++++++++++++++++
 t/t7700-repack.sh                   | 37 +++++++++++++++++++++++++++++
 3 files changed, 86 insertions(+)

diff --git a/Documentation/git-pack-objects.adoc b/Documentation/git-pack-objects.adoc
index 4b60a581a3..c2416a6f14 100644
--- a/Documentation/git-pack-objects.adoc
+++ b/Documentation/git-pack-objects.adoc
@@ -13,6 +13,7 @@ SYNOPSIS
 		   [--no-reuse-delta] [--delta-base-offset] [--non-empty]
 		   [--local] [--incremental] [--window=<n>] [--depth=<n>]
 		   [--revs [--unpacked | --all]] [--keep-pack=<pack-name>]
+		   [--ignore-pack-keep-from=<file>]
 		   [--cruft] [--cruft-expiration=<time>]
 		   [--stdout [--filter=<filter-spec>] | <base-name>]
 		   [--shallow] [--keep-true-parents] [--[no-]sparse]
@@ -195,6 +196,17 @@ depth is 4095.
 	leading directory (e.g. `pack-123.pack`). The option could be
 	specified multiple times to keep multiple packs.
 
+--ignore-pack-keep-from=<file>::
+	Read names of local packs from `<file>`, one per line in the
+	same form as for `--keep-pack`, and treat them as if they had
+	no .keep file, both for `--honor-pack-keep` and when deciding
+	which objects to loosen or keep with `--unpack-unreachable`,
+	`--keep-unreachable` and `--cruft`.
+	This is for callers like linkgit:git-repack[1] that are about
+	to delete those packs: a .keep file that appears on one of them
+	after the caller decided to delete it must not cause its objects
+	to be left out.
+
 --incremental::
 	This flag causes an object already in a pack to be ignored
 	even if it would have otherwise been packed.
diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index 9244d2330c..f6c35f92e4 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -194,6 +194,7 @@ static const char *const pack_usage[] = {
 	   "                 [--no-reuse-delta] [--delta-base-offset] [--non-empty]\n"
 	   "                 [--local] [--incremental] [--window=<n>] [--depth=<n>]\n"
 	   "                 [--revs [--unpacked | --all]] [--keep-pack=<pack-name>]\n"
+	   "                 [--ignore-pack-keep-from=<file>]\n"
 	   "                 [--cruft] [--cruft-expiration=<time>]\n"
 	   "                 [--stdout [--filter=<filter-spec>] | <base-name>]\n"
 	   "                 [--shallow] [--keep-true-parents] [--[no-]sparse]\n"
@@ -5066,6 +5067,36 @@ static void get_object_list(struct rev_info *revs, struct strvec *argv)
 	oid_array_clear(&recent_objects);
 }
 
+/*
+ * Treat the local packs named in "path" as if they had no ".keep" file.
+ * The names are matched like those given with --keep-pack. This has to
+ * happen before anything looks at p->pack_keep, which is read from the
+ * disk only once, when the pack is first seen.
+ */
+static void ignore_pack_keep_from_file(const char *path)
+{
+	struct string_list names = STRING_LIST_INIT_DUP;
+	struct strbuf buf = STRBUF_INIT;
+	struct packed_git *p;
+	FILE *fp = xfopen(path, "r");
+
+	names.cmp = fspathcmp;
+	while (strbuf_getline(&buf, fp) != EOF)
+		string_list_append(&names, buf.buf);
+	if (ferror(fp))
+		die_errno(_("could not read '%s'"), path);
+	fclose(fp);
+	string_list_sort(&names);
+
+	repo_for_each_pack(the_repository, p)
+		if (p->pack_local &&
+		    string_list_has_string(&names, pack_basename(p)))
+			p->pack_keep = 0;
+
+	string_list_clear(&names, 0);
+	strbuf_release(&buf);
+}
+
 static void add_extra_kept_packs(const struct string_list *names)
 {
 	struct packed_git *p;
@@ -5199,6 +5230,7 @@ int cmd_pack_objects(int argc,
 	int rev_list_index = 0;
 	enum stdin_packs_mode stdin_packs = STDIN_PACKS_MODE_NONE;
 	struct string_list keep_pack_list = STRING_LIST_INIT_NODUP;
+	char *ignore_pack_keep_from = NULL;
 	struct list_objects_filter_options filter_options =
 		LIST_OBJECTS_FILTER_INIT;
 	struct repo_config_values *cfg = repo_config_values(the_repository);
@@ -5283,6 +5315,8 @@ int cmd_pack_objects(int argc,
 			 N_("ignore packs that have companion .keep file")),
 		OPT_STRING_LIST(0, "keep-pack", &keep_pack_list, N_("name"),
 				N_("ignore this pack")),
+		OPT_FILENAME(0, "ignore-pack-keep-from", &ignore_pack_keep_from,
+			     N_("ignore .keep files of the packs named in <file>")),
 		OPT_INTEGER(0, "compression", &cfg->pack_compression_level,
 			    N_("pack compression level")),
 		OPT_BOOL(0, "keep-true-parents", &grafts_keep_true_parents,
@@ -5510,6 +5544,8 @@ int cmd_pack_objects(int argc,
 	if (progress && all_progress_implied)
 		progress = 2;
 
+	if (ignore_pack_keep_from)
+		ignore_pack_keep_from_file(ignore_pack_keep_from);
 	add_extra_kept_packs(&keep_pack_list);
 	if (ignore_packed_keep_on_disk) {
 		struct packed_git *p;
@@ -5604,6 +5640,7 @@ cleanup:
 	clear_packing_data(&to_pack);
 	list_objects_filter_release(&filter_options);
 	string_list_clear(&keep_pack_list, 0);
+	free(ignore_pack_keep_from);
 	strvec_clear(&rp);
 
 	return 0;
diff --git a/t/t7700-repack.sh b/t/t7700-repack.sh
index 338f622614..8a6b014c30 100755
--- a/t/t7700-repack.sh
+++ b/t/t7700-repack.sh
@@ -211,6 +211,43 @@ test_expect_success 'objects made unreachable by grafts only are kept' '
 	git cat-file -t $H1
 '
 
+test_expect_success 'pack-objects --ignore-pack-keep-from' '
+	test_when_finished "rm -fr ignore-keep" &&
+	git init ignore-keep &&
+	(
+		cd ignore-keep &&
+		test_commit base &&
+		unreachable=$(git commit-tree -m unreachable HEAD^{tree}) &&
+
+		git rev-list --objects --all $unreachable >objects &&
+		P=$(git pack-objects .git/objects/pack/pack <objects) &&
+		test_commit kept &&
+		git rev-list --objects base..kept >objects &&
+		K=$(git pack-objects .git/objects/pack/pack <objects) &&
+		git prune-packed &&
+		>.git/objects/pack/pack-$P.keep &&
+		>.git/objects/pack/pack-$K.keep &&
+		echo pack-$P.pack >ignore &&
+
+		# Both packs have a .keep file, but only P is named in
+		# "ignore": its reachable objects are packed and the others
+		# are loosened, while K is left alone.
+		git pack-objects --honor-pack-keep --all --reflog \
+			--indexed-objects --unpack-unreachable \
+			--ignore-pack-keep-from=ignore \
+			.git/objects/pack/pack </dev/null &&
+		test-tool find-pack --check-count 2 base &&
+		test-tool find-pack --check-count 1 kept &&
+		test_path_is_file .git/objects/$(test_oid_to_path $unreachable)
+	)
+'
+
+test_expect_success 'pack-objects --ignore-pack-keep-from with a missing file' '
+	test_must_fail git pack-objects --stdout \
+		--ignore-pack-keep-from=does-not-exist </dev/null 2>err &&
+	test_grep "could not open .does-not-exist. for reading" err
+'
+
 test_expect_success 'repack --keep-pack' '
 	test_create_repo keep-pack &&
 	(
-- 
gitgitgadget

