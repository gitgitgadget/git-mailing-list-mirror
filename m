Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012200;
	b=hqJGIQ0iVPIrRNXCXPxTyA5XH9iSwYqN25QXmHPoPfdcNEeRgQkgWLjkNP94mWd8JouT
	 J9f4B83OE6jjR+Q1PifWZIhCkHlib2X8YqLgYiHxiv3HnquW+T7PE3CMufBZ3Qjez4Pfj
	 7KLuEjXO3DJHt8Vr0SIlIS5uMYmnO1C3Akcxv/6d46JI83QOMPderHTIB3Tkcj7vmrxIv
	 5Nh3c5pg4/LvaStflZipeyN4a7OEPJ8D1Ymhz97OkR83eVLlrUB2cqzeW27Ul4swgU5Ti
	 Povt/B3iA6l43uGAhKUkHQGsIk/DbSxMNET0j8jx2/5okOe3M0GL+lbQdcq3GFV3t+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=mJA2OhrDOmRbathPAgrVkfES7Qy8edALEjczaPLlNWk=;
	b=X4Lo79ZIJBr1yvJAxVWEr0JX0cAl03YGvvxFK+e1OHL4XYEwbPlkQ16VW/mAsPqhxMS5
	 d2u1ZY2FQGOmGr72SIZGAkN+9nXAm78/qayHW1H0wJJgqU73JIdSirZ5LFSxiC6ocetM+
	 MT9Yoh+wsOPmxdWd+FKzdE5MfKAxGc3RDP/AMhMxKE7ap0s+PU1a3yQD9Tokq8ynnSfZw
	 bg6vkgftxprCbzXlRATd0EXFM50nO5SM9wNPTqiuKLuJzva0bSdV7fozYkYoS1f5VgWbT
	 15bFjgco90JcFAEjqjUarpZyGlwPpWtZaeghNm12rAm0TaZjx3FpGl2fK7blT8CC+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b41vT+VI;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D95606A68B
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D95606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b41vT+VI
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95270c9b52eso153317985a.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012199; x=1798616999; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mJA2OhrDOmRbathPAgrVkfES7Qy8edALEjczaPLlNWk=;
        b=b41vT+VIuxrgXXrNziUPslSfJWUcjS0JsNqubBFlrfY0yQSziinku63Qx3hHlBwQtk
         Sop8GPy16wRprZ2aUd9Y/0W8+b3s+lIt6+0d5r8JicVSH5zbzjIRZyM2kiXaaEMIFkQ7
         mY9QsMOm85GNzFIzvOezhhLLRaCiLxJl5kzIttemEyHnr9eAce4WNtuyHq9rldk8JZ3o
         rkqRoCDa8Lz3tgWfV3xmDQuSDodiOLP2a/6DVFBJNI0IsHuC1BfD/i0U7/l5+9FfpK86
         +34WxCv+ZzRRMkHvRmTnY6mXrP7bWJ4hJH++CG0oD3MD7V1tFKju0CS2fiRQxmihAOpd
         mBNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012199; x=1798616999;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJA2OhrDOmRbathPAgrVkfES7Qy8edALEjczaPLlNWk=;
        b=yaZbzcNDOjlbyGQ0vm2GC9nrylU8bvTgnQjMy+Gz48yF2S34x+z9bZ3G1PN0kAmL/Z
         Ih35CuS166VVwZUZBCLnUyL8ePn7DV/zlgZirLF7ouTXrLwwMulVG2W1DVhrdr/jWC2b
         jfPZwsyE6tfqYFPLpQbwAWtrivVuOfVhhYpR38CwTX+5mspXqD6Ozaq5P3mFRWGADYz0
         GjTvDZxeUadOjtN5Ub2EkwRiGLr1wicmB7MFYWqpKgrehMSrlCbk7hthzdjjpj6BdLm9
         f2JT9HQwnljl3hmFohIlEF4lITr7CiP2636NnwwnLzHw4tWtc3PFwVK2wuBA9j2PncIz
         xNog==
X-Gm-Message-State: AB4q+uExUQsLpR4wTXO+8uA5GZ5xxQvjS4aqyeg3ZFo9iiiby3kzWRc+
	1brjWydaqVp/u9Xi1l2igu1TQYh8gC6V24i36GvGf9rvC2hPk8VYiqYcW0JBVaZL
X-Gm-Gg: AZFdTZeVBIyABE37FPge/0A262fgT/4F3dKqxXUtTFssa5J082EyOCIbQtQBl9mWeWd
	iVQuww/0GevjCeeul0mS5mNft6wDnOl18KH6J8mfxXTbhSONi5lDrCzqAafjDQ0W8LRd+gl9Mot
	H1ZRs8ogRJYJD0bcugDRd6rQ0zOlrdT8jHlnsvUOEe9/VpiwxkeiFTvnkc6FETKzncA/vq57LNw
	a5Bao5lntndqDoeeJTi2BfLk1pzmU61+Aq33V/tpFXLFlV+rJjYcZiFZZjLZs0ghnmuwYcy/Km+
	Yx5slsAdcKNXBFtwiL5jjiH0TKaYuBdug+2Z/muwtypnxzJTHU/OmSibaBGKFf6J2PwBEOuzrQM
	ARcmCMLIZVsIhIHjmcRF+xfejn06GOvAq1nnE9nB7gNqvZC+ghIpCIrFz6RaD4VjCwpEPtPpJGX
	tjiuEG5FCVgLdHAPMOaOEtNBPMDp0PNIQp7359qwjKE1iCzmknJm95LOnrXWCBF1FZo8ZCV415O
	khmaOQtLhrRkO1TrAxpAYho173djBOnqcp1248h/73xLNUxMYbx/dA8FKm7795WhKg431sLrodt
	9RYfi+2QcDTm2XY8RAs60KE3yINzoJPZtrgxPotwAHU/xHedg9hqBEQ=
X-Received: by 2002:a05:620a:4448:b0:951:66e2:4aba with SMTP id af79cd13be357-95627c1ed3bmr812864385a.11.1798012199083;
        Tue, 22 Dec 2026 23:49:59 -0800 (PST)
Received: from [127.0.0.1] ([57.154.235.244])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm1024308385a.32.2026.12.22.23.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:49:58 -0800 (PST)
Message-Id: <b87319ebba29d1241fdbe2ee135924fd67ddd35b.1798012195.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
References: <pull.2219.git.1789385483.gitgitgadget@gmail.com>
	<pull.2219.v6.git.1798012195.gitgitgadget@gmail.com>
From: "Qin ShiCheng via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 07:49:55 +0000
Subject: [PATCH v6 3/3] repack: tell pack-objects which packs it may delete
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

repack works out which packs are redundant by looking for ".keep"
files when it starts, then runs pack-objects, which looks for them all
over again when it opens the packs. Two scans of the same directory,
seconds apart, with nothing holding them together.

A ".keep" that turns up in between loses objects. The parent did not
see it, so the pack is on its list to delete. The child does see it,
so it leaves that pack to itself: its objects are not copied into the
new pack, not loosened for "-A", not kept for "-k" or "--cruft". The
parent deletes the pack regardless, as repack_remove_redundant_pack()
passes force_delete, which skips the ".keep" check in
unlink_pack_path(). The objects are gone and repack exits successfully.

The gap is easy to land in. index-pack names a pack after its contents
and writes its ".keep" before it renames the packfile into place, so a
"git fetch", or a push being migrated out of its quarantine, that
brings in a pack identical to one we already have puts a ".keep" next
to that pack. Checking for the ".keep" once more right before deleting
would not help: a push holds it for a fraction of a second, and it may
well be gone again by the time pack-objects has finished.

When we may delete packs, that is with "-d" and either "-a", "-A",
"--cruft" or "--geometric", write the names of the packs we may
delete, the non-kept and cruft packs, to a temporary file, and pass it
to every pack-objects we spawn with "--ignore-pack-keep-from".
pack-objects then never treats those packs as kept, whatever appears
on the disk. Every other pack, whether kept when we started or showing
up later, still goes by its ".keep" file, so "--honor-pack-keep"
stays. Otherwise nothing gets deleted and nothing is passed.

The file has one name per line, like the lists of packs we already feed
to pack-objects. A pack with a newline in its name, which only somebody
running pack-objects by hand can create, is not covered and stays as
exposed as before; "--cruft" already dies on one.

The file stays around until repack is done. Put it in the pack
directory, which we have to be able to write to anyway. Do not call it
"tmp_*", as a "git prune" run in the meantime would remove it, and give
it the mode of a temporary pack, as a local "git clone" by another user
may have to copy it.

Unreachable objects of a deleted pack are still dropped by "-a -d", or
by "--cruft-expiration" and "--unpack-unreachable" once they are old
enough, as these drop unreachable objects by design, and a pack written
again under the same name does not make them any younger; what changes
is that the objects that are to be kept no longer go with them.

The tests have a ".keep" appear on the pack about to be deleted as
pack-objects starts, through a "git" wrapper found via "--exec-path",
for "-a", "-A", "-k", "--cruft" with and without an expiration,
"--pack-kept-objects", "--filter" and "--geometric".

Signed-off-by: Qin ShiCheng <qeesung@live.com>
---
 builtin/repack.c            | 23 ++++++++++++++++
 repack.c                    | 26 +++++++++++++++++++
 repack.h                    | 14 ++++++++--
 t/t7700-repack.sh           | 52 +++++++++++++++++++++++++++++++++++++
 t/t7703-repack-geometric.sh | 39 ++++++++++++++++++++++++++++
 5 files changed, 152 insertions(+), 2 deletions(-)

diff --git a/builtin/repack.c b/builtin/repack.c
index 71b3e9f56d..db852ea5cc 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -466,6 +466,28 @@ int cmd_repack(int argc,
 	string_list_sort(&keep_pack_list);
 	existing_packs_collect(&existing, &keep_pack_list);
 
+	/*
+	 * Tell pack-objects which packs we may delete. pack-objects looks
+	 * for ".keep" files on its own, and one that appears on such a
+	 * pack from now on must not make it leave out objects that would
+	 * then be deleted with the pack.
+	 */
+	if (delete_redundant &&
+	    ((pack_everything & ALL_INTO_ONE) || geometry.split_factor) &&
+	    existing_packs_has_non_kept(&existing)) {
+		struct strbuf path = STRBUF_INIT;
+		struct tempfile *non_kept_packs;
+
+		/* Not "tmp_*", which a concurrent "git prune" would remove. */
+		strbuf_addf(&path, "%s/non-kept-packs_XXXXXX", packdir);
+
+		non_kept_packs = xmks_tempfile_m(path.buf, 0444);
+		existing_packs_write_non_kept(&existing, non_kept_packs);
+		po_args.ignore_pack_keep_from = get_tempfile_path(non_kept_packs);
+
+		strbuf_release(&path);
+	}
+
 	if (geometry.split_factor) {
 		if (pack_everything)
 			die(_("options '%s' and '%s' cannot be used together"), "--geometric", "-A/-a");
@@ -684,6 +706,7 @@ int cmd_repack(int argc,
 		cruft_po_args.quiet = po_args.quiet;
 		cruft_po_args.delta_base_offset = po_args.delta_base_offset;
 		cruft_po_args.pack_kept_objects = 0;
+		cruft_po_args.ignore_pack_keep_from = po_args.ignore_pack_keep_from;
 
 		ret = write_cruft_pack(&opts, cruft_expiration,
 				       combine_cruft_below_size, &names,
diff --git a/repack.c b/repack.c
index eecc9ce8bf..c94b3b234d 100644
--- a/repack.c
+++ b/repack.c
@@ -39,6 +39,9 @@ void prepare_pack_objects(struct child_process *cmd,
 		strvec_push(&cmd->args,  "--delta-base-offset");
 	if (!args->pack_kept_objects)
 		strvec_push(&cmd->args,  "--honor-pack-keep");
+	if (args->ignore_pack_keep_from)
+		strvec_pushf(&cmd->args, "--ignore-pack-keep-from=%s",
+			     args->ignore_pack_keep_from);
 	strvec_push(&cmd->args, out);
 	cmd->git_cmd = 1;
 	cmd->out = -1;
@@ -166,6 +169,29 @@ int existing_packs_has_non_kept(const struct existing_packs *existing)
 	return existing->non_kept_packs.nr || existing->cruft_packs.nr;
 }
 
+void existing_packs_write_non_kept(const struct existing_packs *existing,
+				   struct tempfile *f)
+{
+	struct string_list_item *item;
+	FILE *out = fdopen_tempfile(f, "w");
+
+	if (!out)
+		die(_("could not open tempfile %s for writing"),
+		    get_tempfile_path(f));
+
+	for_each_string_list_item(item, &existing->non_kept_packs)
+		fprintf(out, "%s.pack\n", item->string);
+	for_each_string_list_item(item, &existing->cruft_packs)
+		fprintf(out, "%s.pack\n", item->string);
+
+	if (close_tempfile_gently(f)) {
+		int save_errno = errno;
+		delete_tempfile(&f);
+		errno = save_errno;
+		die_errno(_("could not close non-kept packs tempfile"));
+	}
+}
+
 static void existing_pack_mark_for_deletion(struct string_list_item *item)
 {
 	item->util = (void*)((uintptr_t)item->util | DELETE_PACK);
diff --git a/repack.h b/repack.h
index 9f95e3a26f..6b9b0ab8fb 100644
--- a/repack.h
+++ b/repack.h
@@ -19,6 +19,11 @@ struct pack_objects_args {
 	int path_walk;
 	int delta_base_offset;
 	int pack_kept_objects;
+	/*
+	 * A file naming the packs this repack may delete, for
+	 * pack-objects' "--ignore-pack-keep-from"; the path is borrowed.
+	 */
+	const char *ignore_pack_keep_from;
 	struct list_objects_filter_options filter_options;
 };
 
@@ -28,6 +33,7 @@ struct pack_objects_args {
 }
 
 struct child_process;
+struct tempfile;
 
 void prepare_pack_objects(struct child_process *cmd,
 			  const struct pack_objects_args *args,
@@ -84,6 +90,12 @@ struct existing_packs {
 void existing_packs_collect(struct existing_packs *existing,
 			    const struct string_list *extra_keep);
 int existing_packs_has_non_kept(const struct existing_packs *existing);
+/*
+ * Write the names of the non-kept and cruft packs, the ones a repack may
+ * delete, to "f", one per line, for pack-objects' "--ignore-pack-keep-from".
+ */
+void existing_packs_write_non_kept(const struct existing_packs *existing,
+				   struct tempfile *f);
 int existing_pack_is_marked_for_deletion(struct string_list_item *item);
 void existing_packs_retain_cruft(struct existing_packs *existing,
 				 struct packed_git *cruft);
@@ -142,8 +154,6 @@ void pack_geometry_remove_redundant(struct pack_geometry *geometry,
 				    bool wrote_incremental_midx);
 void pack_geometry_release(struct pack_geometry *geometry);
 
-struct tempfile;
-
 enum repack_write_midx_mode {
 	REPACK_WRITE_MIDX_NONE,
 	REPACK_WRITE_MIDX_DEFAULT,
diff --git a/t/t7700-repack.sh b/t/t7700-repack.sh
index 8a6b014c30..1f9cb6f35f 100755
--- a/t/t7700-repack.sh
+++ b/t/t7700-repack.sh
@@ -964,4 +964,56 @@ test_expect_success '--path-walk keeps blobs from tagged trees at already visite
 	)
 '
 
+# Put two reachable commits and an unreachable one into a single pack X in a
+# new repository "keep-race", run "git repack" with the given options and
+# have a ".keep" appear on X as pack-objects starts, i.e. after the repack
+# has decided to delete X. The unreachable commit is saved in the file
+# "keep-race/unreachable".
+keep_race_repack () {
+	git init keep-race &&
+	(
+		cd keep-race &&
+		# The blob of "base" is not in the index, so --filter=blob:none
+		# leaves it to its second pack-objects.
+		test_commit base file &&
+		test_commit next file &&
+		git commit-tree -m unreachable HEAD^{tree} >unreachable &&
+
+		git rev-list --objects --all $(cat unreachable) >objects &&
+		X=$(git pack-objects .git/objects/pack/pack <objects) &&
+		git prune-packed &&
+
+		mkdir shim &&
+		write_script shim/git <<-EOF &&
+		test "\$1" = "pack-objects" &&
+		>"$(pwd)/.git/objects/pack/pack-$X.keep" &&
+		>"$(pwd)/keep-created"
+		GIT_EXEC_PATH="$GIT_EXEC_PATH" exec "$GIT_EXEC_PATH/git" "\$@"
+		EOF
+
+		git --exec-path="$(pwd)/shim" repack "$@" &&
+		test_path_is_file keep-created &&
+		test_path_is_missing .git/objects/pack/pack-$X.pack &&
+		git fsck
+	)
+}
+
+for args in "-a -d" "-a -d --filter=blob:none"
+do
+	test_expect_success "a .keep that shows up mid-repack loses nothing: $args" '
+		test_when_finished "rm -fr keep-race" &&
+		keep_race_repack $args
+	'
+done
+
+for args in "-A -d" "-A -d --pack-kept-objects" "-a -k -d" "--cruft -d" \
+	    "--cruft --cruft-expiration=1.week.ago -d"
+do
+	test_expect_success "a .keep that shows up mid-repack loses nothing: $args" '
+		test_when_finished "rm -fr keep-race" &&
+		keep_race_repack $args &&
+		git -C keep-race cat-file -e $(cat keep-race/unreachable)
+	'
+done
+
 test_done
diff --git a/t/t7703-repack-geometric.sh b/t/t7703-repack-geometric.sh
index f3a0650cfe..7a5e3b9ada 100755
--- a/t/t7703-repack-geometric.sh
+++ b/t/t7703-repack-geometric.sh
@@ -541,4 +541,43 @@ test_expect_success 'geometric repack works with promisor packs' '
 	)
 '
 
+test_expect_success 'a ".keep" that shows up mid-repack does not lose objects' '
+	test_when_finished "rm -fr race" &&
+	git init race &&
+	(
+		cd race &&
+
+		test_commit kept &&
+		test_commit pack &&
+
+		KEPT=$(git pack-objects --revs $packdir/pack <<-EOF
+		refs/tags/kept
+		EOF
+		) &&
+		git pack-objects --revs $packdir/pack <<-EOF &&
+		refs/tags/pack
+		^refs/tags/kept
+		EOF
+		git prune-packed &&
+
+		# Neither pack is twice the size of the other, so both are
+		# rolled up and deleted. Have a ".keep" appear on one of them
+		# as pack-objects starts, after the repack has decided to
+		# delete it; its objects must still end up in the new pack.
+		mkdir shim &&
+		write_script shim/git <<-EOF &&
+		test "\$1" = "pack-objects" &&
+		>"$(pwd)/$packdir/pack-$KEPT.keep" &&
+		>"$(pwd)/keep-created"
+		GIT_EXEC_PATH="$GIT_EXEC_PATH" exec "$GIT_EXEC_PATH/git" "\$@"
+		EOF
+
+		git --exec-path="$(pwd)/shim" repack --geometric 2 -d &&
+		test_path_is_file keep-created &&
+		test_path_is_missing $packdir/pack-$KEPT.pack &&
+
+		git fsck
+	)
+'
+
 test_done
-- 
gitgitgadget
