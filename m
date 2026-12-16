Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410900;
	b=qNQLu7fJJYp/Ee9VtImiE/Qs4V+lc/rrge359mP8iOJrFnV3Y17WrXHR4vo9EPy/G/sD
	 B5B7i7ahznLiCyzKQJeksZ41hkmLVu36rolqltEG2MEGwfXeZRuOAH6T43AOEvuzbPlUB
	 LVzw9HXoC3Nwd66CEyGJTDbKmDaszaaxLBi8usbviocO9bYDUQ9kgNIf+gl8sfUjY7c3k
	 WM3OSNTrqPpwl3MJ64Up24Uu72tSlgX4emaVd+KzTIjxolMWEVepbhdcNXZa0AXjl4H8x
	 0Y/ywHe0Ig2zxzbuNJVtxcNc/CmH/fIfc64REVyZsnJs4a7bsQ4D13Vlry8EGNaQGLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jf6rc6uqkXcK5Mzhi57QiyMo7ADDC2B/m17V6G9b9fU=;
	b=KkGhQCqoa7PxRP4Qeco1//+1+9qgLFo152lHr/7j0NBZi1Op+z5bu963kCvfPkVrKZXn
	 7jKF5f0IsHDt90ATli4P0r2ptEJYsGR+mUkU0bRsLuESj80Obb622ML/8pkLfhn8qkKBW
	 UTHDqIVFeoClZiWzAAiAMSK0VsXyE2/16cQHXOUhyfoVyF8H/0/rZfdXM/TEM4WraBrF5
	 fdT2IztE6nW1RZwfIpp9jMVMHyFTeeeo+a1niFTtmQr3N3sYGygNroo/L6d7a0OLXkoxz
	 8VuZagCpd5mEXbbHNBYkbf/3UQ4SB7eTvFgJd3QafqyMSbPOii8vlrKPWwLGqs4nwKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=On7u64qj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D817606A327
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D817606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=On7u64qj
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52748f6330so247600466b.1
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 00:48:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797410898; cv=none;
        d=google.com; s=arc-20260327;
        b=Id0zE3L1SKU+9bIA+CgRSkB6ctTP6X7qJHJ7N/nWaUw40KyGOIay1dnjjx8+HagZcM
         68b0g4/+zKAiiw8xpdRaRQ2ZIlC5oJD8M1twqWVNGg9ojYAFRuk5JmVWsTwYulCTBPrk
         X91Aj/cHhuWjTps7HDSaaXmRhD6bUy8evIKYxeEnCOaf60ZB2griWrYKx+3wM02ZUmCb
         Ws32wFKKNmnxzDITQu9Bvrjn5oNnuacv9RHxUYO6ksPJhXU54jSCKMI0lF+cr/A1PyET
         Gk764Pqo50Brap2+wlxfQLysncKGS2zeTlC4VkTPJMbZElCWSFgGlB5HBG7LEvs3tntP
         Uozw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jf6rc6uqkXcK5Mzhi57QiyMo7ADDC2B/m17V6G9b9fU=;
        fh=1/3dtt18tXnIvB8syWQ2wTvDn6umrk66dlnjmb+I9bo=;
        b=opvRGTg1c4qgOTSQAiSJf4iE2pCBSEbG8MJJWooQe5CO6ZW2QY+m07BWS7BjOv1M03
         4fklFtElBkVxLZGqjR92OOPq5cws3vzawxTR17WSbwoVWGUrCj1LDT3M8Baa7vKPw55g
         1LOOUgKgDvytmF/FB8oqxUPM2fNJBlR6677Y4lsfg7pNwhdYlZykwm54BXM73jlU35G7
         IcXFLlWqTT5xy+LohpZbeNWtHvFD51V4nfXtF50OMo6k7+Ja1hFkmBwb3ROZFm9/XGqo
         WRZW3X9v14Ni1+E31s0f0a1CQ4r5cItliq5NE0GwBFoEw4STXhvG+l/UPRJDEwj652/3
         Dakw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410898; x=1798015698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jf6rc6uqkXcK5Mzhi57QiyMo7ADDC2B/m17V6G9b9fU=;
        b=On7u64qjSh6y5elojavSLIl4x+FhEibLLKEiFM/B61zS4IVbljLewGz1BDT2fNfyaH
         R0l/TOsvtvv7AU0hMjSwlXBQIt3MHTargUZl8BbEVyjTO6mcDxc7RHHOklthk/dXebfv
         7oJiKAwFZXyFlrAkNqcGcx8RXN+eBlW6fqHf5UzNFAw34LzFLyBpFYa1wiOS4eV/kRsl
         cdBNkwecl2JonzQA3uZ+ol385DjtaPAYHAUzY5yqsAtfmyh2K09BO4tCIZmjWnMrAqI3
         W70jefyUxIdeXjrU9UcgmTFCLq0y4YWKEcKSPgAKlfiZzPR7nfPbRazAL41Gip6q2fuu
         VBIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410898; x=1798015698;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jf6rc6uqkXcK5Mzhi57QiyMo7ADDC2B/m17V6G9b9fU=;
        b=nKoG73HvmgK4EsQgGY16hRuBViDvTZttZVp3urVhKelMG+ZpuTFwUIxMN6yAgVG5JF
         v/7LTTCPnfmZYt0JsWZrIAKZ3nRftDkijFrfrT1RSr6X4TxBYWMUJx4yUfRwmJ0IgMeo
         Vlu+Sf/Qp3LepFVs/scvJ1OwJtSu9fM6jgGhl4X5kiqW8DBAMSZ3awHBzAPKrWF65AgB
         SiwnT34At/Y8WmdrzOY/biKxdwPcopkZoh96f+QjsFuBXwjfEHmn9HhAfimipDffNqTZ
         Jp2to6qjd+Gys3Je00dLKPVrzVCbqqprfbrDfZEAJdOalR7srhcR4E6/rItoRuqNPXBA
         SuVg==
X-Gm-Message-State: AB4q+uH48arv0TvS9wvQovXTnfX5562Wh10qrLa3WazJc4BnP2U2gO6y
	TlVpmWY5K97BvuVzUdPDQZjVAMz6+AEweQHRtNBmSHfvfvus+e3nI93K0BwV5Klf8emu5vyph55
	ObhH98Kg8E0FRMmyz2xutoleZiif78DYw3Twu
X-Gm-Gg: AZFdTZdMA6Gc8A2mgEDJjB7Ss4z8kVjevnhU5DmLAjkUf75hH7Qp9JTYKkKWG6bg0Cp
	6hc10F+cJyGn+ZO+ITr8GFWOzi/Oq8mWPqFoD3l1XyADUUa7yHz8LGa1efGhk3+JmmAmwn5799v
	ZsG267BemzusvnDV8oL4T8XRXlxzccIy9ytZ68E6fV2Z8nP+i87I14pJiJZI+nk58xqpoGNXqDa
	nTU5ZxX5/xgR0blJeETLlrueMsVgJSzQOTOH+4VQJFrTet/XlD15/GnjbzFBPToCYPPJ1FIDqu+
	BPDkqHYpFihze8otiYqyUrkQu4yjPONme8plMVkXcqTDeTzxTSSUdNvGUU73RWce1wUw9iXM0ZC
	ahwpFoj5HJQVQsxwJelgP0dXkWrP3nuuF++omYhVYwIqzHA8feFh1YaOVjg==
X-Received: by 2002:a17:907:519b:b0:c55:8609:1d33 with SMTP id
 a640c23a62f3a-c5674ff4148mr95612366b.24.1797410897833; Wed, 16 Dec 2026
 00:48:17 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xmqqv74v7ntm.fsf@gitster.g> <CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
 <xmqqa4m60ysw.fsf@gitster.g>
In-Reply-To: <xmqqa4m60ysw.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Wed, 16 Dec 2026 09:47:40 +0100
X-Gm-Features: Aa3M54riDUND-OPBsG0QpHCXvzCa0l8P_csItn9K09nw7JZcbu8GCI_Q1sX-KiI
Message-ID: <CAHwyqnU_8EcCs7Ud_DFEhfDftq5osmz253SqURv07Mzx--4=Eg@mail.gmail.com>
Subject: Re: What's cooking in git.git (Dec 2026, #03)
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:00=E2=80=AFAM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> Harald Nordgren <haraldnordgren@gmail.com> writes:
>
> >> * hn/reflog-operations (2026-11-07) 2 commits
> >>  - pretty: add %gb to name the branch of each reflog entry
> >>  - reflog: name the strings that mark switches, renames and rebase ste=
ps
> >>
> >>  The 'git reflog' and 'git log -g' commands have learned the '%gb'
> >>  format placeholder, which decorates each reflog entry with the name o=
f
> >>  the branch HEAD was on when the entry was recorded, parsing the
> >>  historical branch name even during a rebase.
> >>
> >>  Needs review.
> >>  source: <pull.2448.v5.git.git.1794052536.gitgitgadget@gmail.com>
> >
> > Let's abandon this. I don't see myself actually using it in this format=
.
> >
> >> * hn/status-compare-branches-default (2026-10-25) 1 commit
> >>  - status: compare against both upstream and push branch by default
> >>
> >>  The default behavior of 'git status' has been updated to compare
> >>  the current branch against both its upstream and push tracking
> >>  counterparts.  This makes it easier for users with triangular
> >>  workflows to see all relevant comparisons without needing to
> >>  configure 'status.compareBranches'.
> >>
> >>  Needs review.
> >>  cf. <CALnO6CBD2aGg_wDZZsT-mWJ99MXYUycx32JfsK8zJXfcmjTBDw@mail.gmail.c=
om>
> >>  source: <pull.2458.v3.git.git.1792925493844.gitgitgadget@gmail.com>
> >
> > Let's abandon this, there is no support except from me and Ben Knoble.
>
> Considering how much reviewer bandwidth was already invested in these
> topics, it feels rather rude to unilaterally retract a topic like this,
> but that is a sunk-cost fallacy.

From my reading of the guidelines, the nice thing to do is to retract
early. Maybe this should have been retracted even earlier though?

> The lack of review is a sign that
> other people are not all that interested in these topics, either, so it
> is unlikely that anybody would step up to take them over, so I would
> drop these from my tree.

If interest resurfaces, I will happily take it up again. I still
believe in the future, nothing has changed there.

> Is there something we can do better from now on?
>
> We want to see topics that attract no interest abandoned at a much
> earlier stage.  An author assisted by AI/LLM can however keep rerolling
> a topic with apparent enthusiasm indefinitely to keep it on the "What's
> cooking" report, once it hits 'seen'.
>
> I have been trying to tighten the threshold to queue a topic to 'seen'
> and list it in the "What's cooking" report since this barrage of AI/LLM
> assisted patches started to surge.  Perhaps we need to be even stricter?
>
> Another thing all of us probably should do is to question the intent of
> each topic we review even more.  A patch series that perfectly
> implements a feature nobody wants may have no grammos or typos in its
> proposed log messages, may not break any existing tests, or may add new
> tests that it itself passes.  These are important things for reviewers
> to ensure, but the effort to do so is wasted if the feature it adds is
> what nobody wants.  I am not sure how to solidly encourage this.

Forgive me for being a bit blunt: But I don't understand why this is
difficult to ensure.

To me it's a bit of a mystery why we are reviewing before it's decided
if the feature is worth having. Reasons I could think of why:

- It's fun to review?
- It itches to point out something sub-optimal someone is doing?
- Fear that it might later get merged in its current state?

For me it's implicit that reviewing something is the indicator that
the reviewer sees value and wants to help drive it across the finish
line. But I have learned over time that this is not the case here.

We are saying that reviews are the scarce resource, and yet it gets
spent on topics that the reviewer sees no value in. And that
contributes to the aforementioned scarcity.

LLM or no LLM, I have never contributed a topic that I didn't believe in my=
self.


Harald
