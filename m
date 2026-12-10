Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905718;
	b=Wt3bEH6EkBSqT/hz6fxDfmdEv6i1AgLzIgIsuQah23tL55MoCyT0CfGhkbN01mX0rtQQ
	 7wgPi4Zm9F31CIaTmtzX8zG08B/aHsYxJoZaiK4Wu9XK36qi+XCtd/u3nSfhsKh+EJZ8z
	 jBLD87JtyQB3avhPvOT423Ep/W9QhGkZkfpby1xbI3vX5dx9eR2KGR71VRYys/eQb4Urp
	 uybzsPKw7v4AVEQxj6vyHaeSLJtsO3CBF0i41Xg+HMHJdyv/XDJfXJi2g6lb1bNlAAKyK
	 +TInasqIQa6zguGFrJlk7yQiWoapoP2N95ZHZV7DoqvlzbjzeFcCyzVs/bVO1mAq+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=L6/HhIrD9l8dIBIzcG350UZIc3OXsxdvnAZDd3r8Mlk=;
	b=T1EOO42WUr9LZkTOiDiVES/ejxdUCwXgzTB/f7RvA4XvMGK51y24QoybA2PRg44aUoJ1
	 LiTrokmKIh397j+52LLcccKFl5+/SUlwGAKZMn1uyjK4Vgl1LzCMfsjw/uWeDNNJVd7F1
	 /VP4mb4qdrzbiz94dmN5n3GQHg4y4EYTZcfywg7A0HY3s64XkETgYtqFebzB0w0UhnCwv
	 EnsNgv92y2vE0tX+SY/eWDUFI6G2PpsnWeXcz/sdK9P7m8aGGZYNlwfy/EDRx7Qmw0QMZ
	 n8T0a+0qjvhaddk6yzdtsICZT2JWq4/PRGOJzR5Sg5++uRdMueVVetj0HIlVDVk9wuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbIsLvxG;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A845B606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A845B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbIsLvxG
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213922de73so31396456d6.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 04:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905716; x=1797510516; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6/HhIrD9l8dIBIzcG350UZIc3OXsxdvnAZDd3r8Mlk=;
        b=qbIsLvxGpNyFVJtAfjdT7dPZzggXt4OZiSfj0n41NsmTNyFg3HAWUb25GkRu+dKPk6
         zw6Dco4xIUCh/Mc9tEEo/lFbkPb7kO+vOSbY4+z+CH0Rs7huBIKYvoOaL2jySeQeU7SS
         +37qM4cEnHS0c0DzZag2JrXTx0tht9sFXOpCDyoObayqdI2NKsTOIp+Xv8tvLJbalJnw
         iw9bn6hp8iejUIYdXyEkeH9/FC7O57DaBzT8UhrGNLJfTWxBYkEprjmhWkUkr4WQgkri
         2+TKKIo4IJdp4wQZLUrwjvUlXs7Pj0oN0jPBzLuo3o3VL+A/pROk33RJp6U898xdYeUv
         m2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905716; x=1797510516;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6/HhIrD9l8dIBIzcG350UZIc3OXsxdvnAZDd3r8Mlk=;
        b=0ed8nSHTKeHtMldE+1EnjlkAmxYz6hTRciGu6o/+3MUoxHf/GLw3LtoLHC6/LrWgie
         T4VmvdRGXK8v8ObOIqaWfqLN7Oe2V6qUahORaC5hqJtDCgsbRW/LxIghOMlWFPHYZKuu
         rjjAlZ4ORrTMbi3CcD4WgJQJVsRh1HRJfYv1xaNXGSY641JiM9WATOG/48LhDRM3L3uQ
         urnRIXz1WrnED/kX7HFNirleIDjzB3fj8WcOxePMSWKe+qJhGQTVODVjojPIt6sb+x8x
         DfyydeACETbh8O0kwsPPNvXFVxaZAcWQ0tZDBaMQg026qDvrYW2csG+Tx3EsL0jZMIkM
         y/vA==
X-Gm-Message-State: AB4q+uF3tvmydpNkDztgpXBbq+0d8M1w4OLmOe1mmmLviI3AxkXKIjcg
	zcwTJBfly6xruWe2DBvm7b1AJsGFM/LK2feLg2uS0+TxV/W2fJCQn3oxwgByuw==
X-Gm-Gg: AZFdTZfihsFGJz4OeRAaVcelireY2wa5w9nP95C6LNOgDIVfZAX+E8JDH6dehkuHJzY
	5w4hcv6sSqexYu7RFTcS4eVHhk4oAlHmiCm0B4Ilc90wS+7OGG5K4krygCmcTFE4MOP0I71ItxR
	6A176trn0V2jquPU3stfoQkVGtZy6dL7HWR9539FIBb3z0d1fyIlYtIy8hV8fVjd1lzLlPfgowg
	LPSEvY2BafBYITPcmknnUI70FdLckTXAw9cMj0aiHwBBlRgcZ7ty0UtQEidxSeTHod4lLLJIKU7
	iw4r/EYqVDvf4of1fy5OIxQY88+xCbUCzJQvi9M8qPkhys/ALcap02tJyJDtzxARZTcG9O3CuBZ
	bt4jUMOUwTmpNCoGWAwdkv/XemWPFVv0jA3blB7RVLVWBQb0dU3bGaAbJPHGh0BonZKk8LTaPJr
	DdTcoZYaSe6gkQAlAx1VOoMxTBZUkjMjdhwbj/4FLlUKdcAe1lTsWOuweicAp8sQb90DGP+u7M4
	TH6MF88etHf5yP6gQV4d/kXhRWf54PURIVY0YgBuOaiDq3mLBJ3l01VCg6ZiyDxpiNzjk5N8ue1
	Q+oftx3FNFI1YRa3KM1ddgpTj0ofDfCs
X-Received: by 2002:a05:6214:d64:b0:921:be93:8d59 with SMTP id 6a1803df08f44-923c3699dd8mr86789046d6.9.1796905716238;
        Thu, 10 Dec 2026 04:28:36 -0800 (PST)
Received: from [127.0.0.1] ([135.237.100.4])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3128c6esm40631216d6.14.2026.12.10.04.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:28:35 -0800 (PST)
Message-Id: <pull.2479.v2.git.git.1796905715268.gitgitgadget@gmail.com>
In-Reply-To: <pull.2479.git.git.1793632435937.gitgitgadget@gmail.com>
References: <pull.2479.git.git.1793632435937.gitgitgadget@gmail.com>
From: "Antonin Delpeuch via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 12:28:35 +0000
Subject: [PATCH v2] doc: document the current project governance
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
Cc: Christian Couder <christian.couder@gmail.com>,
    Jiang Xin <worldhello.net@gmail.com>,
    Antonin Delpeuch <antonin@delpeuch.eu>,
    Antonin Delpeuch <antonin@delpeuch.eu>

From: Antonin Delpeuch <antonin@delpeuch.eu>

The social structures and conventions in place in the project are
not necessarily obvious to its members, especially to newcomers.
Misunderstandings about the expectations of the community concerning
certain processes can potentially lead to conflicts or friction.
The ways in which the Git project functions could potentially be
improved too, but identifying areas where improvement is needed
is more difficult if the existing conventions haven't been spelt out
explicitly.

Document the existing project governance in a new page of the
technical documentation. Describe our current ways of working
without claiming to set those in stone as policies.

Signed-off-by: Antonin Delpeuch <antonin@delpeuch.eu>
---
    doc: document the current project governance
    
    Changes since v1:
    
     * wrap lines around 80 characters
     * mention the Discord and IRC channels
     * clarify the role of the SFC
     * clear up all notes by replacing them by a description of the existing
       structures

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2479%2Fwetneb%2Fgov_doc-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2479/wetneb/gov_doc-v2
Pull-Request: https://github.com/git/git/pull/2479

Range-diff vs v1:

 1:  6afe07b25c ! 1:  58c6ee73c1 doc: document the current project governance
     @@ Documentation/Governance.adoc (new)
      @@
      += Governance of the Git project
      +
     -+This document describes the social structures in place in the Git project. It intends to be neither prescriptive, nor express a judgment on the merit of those existing ways of working.
     ++This document describes the social structures in place in the Git project. It
     ++intends to be neither prescriptive, nor express a judgment on the merit of
     ++those existing ways of working.
      +
      +== Scope
      +
     -+The Git project develops a free and open source distributed version control system.
     -+The scope of the project covers https://git-scm.com/install/source[the git.git repository],
     -+associated repositories hosted under the https://github.com/git[git GitHub organization] and the <git@vger.kernel.org> mailing list.
     -+Other spaces are considered external to the Git project for the purposes of this document.
     -+
     -+[NOTE]
     -+====
     -+Not knowing exactly what is considered part of the Git project or a third-party project, I have left the following repositories and initiatives out of the scope of this document for now, but I am not sure about this choice:
     -+
     -+* https://github.com/git-for-windows/git[Git for Windows]
     -+* https://github.com/j6t/git-gui[git-gui]
     -+* https://github.com/j6t/gitk[gitk]
     -+
     -+====
     ++The Git project develops a free and open source distributed version
     ++control system. The scope of the project covers
     ++https://git-scm.com/install/source[the git.git repository],
     ++associated repositories hosted under the
     ++https://github.com/git[git GitHub organization] and the <git@vger.kernel.org>
     ++mailing list. Other spaces are considered external to the Git project for the
     ++purposes of this document. For instance, the Discord and IRC channels used by
     ++the project are autonomous, managed independently from the roles described here.
      +
      +== Roles
      +
      +=== Maintainer
      +
      +The maintainer is the head of the project.
     -+Their primary responsibility is to select patches submitted to the mailing list and integrate them in the git.git repository, to which they have an exclusive write access.
     -+The maintainer is Junio C Hamano, who was nominated by Linus Torvalds in 2005.footnote:[https://lore.kernel.org/git/Pine.LNX.4.58.0507262004320.3227@g5.osdl.org/[Meet the new maintainer], Linus Torvalds, 26 Jul 2005]
     -+
     -+When they take a break, the maintainer delegates their responsibilities to others. There are no firm plans about what would happen if the current maintainer was to retire, but
     -+there is interest in preparing for such a possibility.footnote:[https://lore.kernel.org/git/ZwAIM6GO3VtoG3ZM@pks.im/[Re: the latter half of october, the maintainer goes offline], Patrick Steinhardt, 4 Oct 2024]
     ++Their primary responsibility is to select patches submitted to the mailing
     ++list and integrate them in the git.git repository, to which they have an
     ++exclusive write access. The maintainer is Junio C Hamano, who was nominated by
     ++Linus Torvalds in 2005.footnote:[https://lore.kernel.org/git/Pine.LNX.4.58.0507262004320.3227@g5.osdl.org/[Meet
     ++the new maintainer], Linus Torvalds, 26 Jul 2005]
     ++
     ++When they take a break, the maintainer delegates their responsibilities to
     ++others. There are no firm plans about what would happen if the current
     ++maintainer was to retire, but there is interest in preparing for such a
     ++possibility.footnote:[https://lore.kernel.org/git/ZwAIM6GO3VtoG3ZM@pks.im/[Re:
     ++the latter half of october, the maintainer goes offline], Patrick Steinhardt,
     ++4 Oct 2024]
      +
      +=== Project Leadership Committee
      +
     -+The Project Leadership Committee (PLC) liaises between the project and the Software Freedom Conservancy, Git's fiscal sponsor.
     -+They coordinate on a private mailing list reachable at <git@sfconservancy.org>.footnote:plc[https://lore.kernel.org/git/20180816224138.GA15490@sigill.intra.peff.net/[Git Project Leadership Committee], Jeff King, 16 Aug 2018] Their responsibilities are:
     ++Git is a "member project" of Software Freedom Conservancy (SFC), which serves as
     ++"fiscal sponsor" for the project, by providing non-profit administrative, financial
     ++and legal infrastructure.
     ++The Project Leadership Committee (PLC) liaises between the project and the SFC.
     ++They coordinate on a
     ++private mailing list reachable at
     ++<git@sfconservancy.org>.footnote:plc[https://lore.kernel.org/git/20180816224138.GA15490@sigill.intra.peff.net/[Git
     ++Project Leadership Committee], Jeff King, 16 Aug 2018] Their responsibilities are:
      +
      +* to approve project expenses footnote:plc[]
     -+* to oversee the use of the GIT trademark, following the https://git-scm.com/about/trademark[policy] footnote:[https://lore.kernel.org/git/CAP8UFD3WQ64FuXarugF%2BCJ_-5sFNBCnqPE0AEBK-Ka78ituKTg@mail.gmail.com/[Handling the Git trademark], Christian Couder, 13 Sep 2022]
     -+* to enforce the code of conduct footnote:[https://github.com/git/git/blob/master/CODE_OF_CONDUCT.md[Git Code of Conduct]]
     -+* to produce an annual report of their activities, sent on the mailing list footnote:[https://lore.kernel.org/git/aNblfuTDdtxLdImC@nand.local/[Git / Software Freedom Conservancy status report (2025)], Taylor Blau, 26 Sep 2025]
     ++* to oversee the use of the GIT trademark, following the
     ++  https://git-scm.com/about/trademark[policy]
     ++  footnote:[https://lore.kernel.org/git/CAP8UFD3WQ64FuXarugF+CJ_-5sFNBCnqPE0AEBK-Ka78ituKTg%40mail.gmail.com/[Handling
     ++  the Git trademark], Christian Couder, 13 Sep 2022]
     ++* to enforce the code of conduct
     ++  footnote:[https://github.com/git/git/blob/master/CODE_OF_CONDUCT.md[Git Code of Conduct]]
     ++* to produce an annual report of their activities, sent on the mailing list
     ++  footnote:[https://lore.kernel.org/git/aNblfuTDdtxLdImC@nand.local/[Git
     ++  / Software Freedom Conservancy status report (2025)], Taylor Blau, 26 Sep 2025]
      +
      +The committee consists of at least three members, who currently are:
      +
     @@ Documentation/Governance.adoc (new)
      +* Ævar Arnfjörð Bjarmason
      +* Taylor Blau
      +
     -+Those members are renewed by cooptation, after consultation with the community. When doing so, the over-representation of an employer in the PLC is avoided.footnote:[https://lore.kernel.org/git/20180821020849.GA2527@sigill.intra.peff.net/[Re: Git Project
     -+Leadership Committee], Jeff King, 20 Aug 2018]
     -+
     -+NOTE: Is there any existing process for leaving the PLC? (for instance, if someone has become inactive in the project or is in conflict with the rest of the project's leadership)
     ++Those members are renewed by cooptation after consultation with the community.
     ++When doing so, the over-representation of an employer in the PLC is
     ++avoided.footnote:[https://lore.kernel.org/git/20180821020849.GA2527@sigill.intra.peff.net/[Re:
     ++Git Project Leadership Committee], Jeff King, 20 Aug 2018]
     ++There are no particular criteria for leaving the PLC.
     ++footnote:[https://lore.kernel.org/git/xmqqmrrqg7uf.fsf@gitster.g/[Re:
     ++{startsb}PATCH{endsb} doc: document the current project governance], Junio Hamano, 2 Nov 2026]
      +
     -+=== Security team
     ++=== Security group
      +
     -+The security team triages vulnerability reports sent to the project.
     ++The security group triages vulnerability reports sent to the project.
      +They do so on the private mailing list <git-security@googlegroups.com>.
     -+This team also includes people operating widely used git hosting sites and packagers.footnote:[https://lore.kernel.org/git/xmqqbj9d3y9x.fsf@gitster.g/[A note from the maintainer], Junio C Hamano, 1 Oct 2026]
     -+
     -+[NOTE]
     -+Is the list of subscribers to git-security public? +
     -+How does one gain and lose access to this list? +
     -+Does Johannnes Schindelin play a particular role in the security team? https://lore.kernel.org/git/5cc325c6-579e-4fed-7071-a3ff98d51ccb@gmx.de/[He seems to
     -+have the lead in triaging vulnerability reports], but I can't really tell to what extent
     -+
     -+=== Localization maintainer
     -+
     -+Jiang Xin coordinates the localization of Git by maintaining https://github.com/git-l10n/git-po[git-po].
     -+
     -+NOTE: How would their successor be appointed?
     ++This group also includes people operating widely used git hosting sites and packagers,
     ++so that they get advance notification of vulnerabilities.footnote:[https://lore.kernel.org/git/xmqqbj9d3y9x.fsf@gitster.g/[A
     ++note from the maintainer], Junio C Hamano, 1 Oct 2026]
     ++Joining the group can be requested by sending an email to the group
     ++itself.footnote:[https://lore.kernel.org/git/xmqq4idtke19.fsf@gitster.g/[Re:
     ++{startsb}PATCH{endsb} doc: document the current project governance],
     ++Junio Hamano, 6 Nov 2026]
     ++
     ++=== Localization
     ++
     ++The localization coordinator coordinates the localization of Git by
     ++maintaining https://github.com/git-l10n/git-po[git-po].
     ++They delegate the maintenance of translations in each language to a dedicated
     ++team.footnote:[https://github.com/git-l10n/git-po/blob/e2f4045fc459872868aad25906ba7bec57ae112d/po/README.md#translation-process-flow[Translation
     ++Process Flow], Ævar Arnfjörð Bjarmason, 22 May 2022] The current localization
     ++coordinator is Jiang Xin. The git-po repository is hosted in the
     ++https://github.com/git-l10n[git-l10n] GitHub organization, where both the
     ++localization coordinator and project maintainer are owners.
      +
      +=== Website maintainers
      +
     -+The https://git-scm.com[git-scm.com] and https://git.github.io[git.github.io] websites are maintained by members of the https://github.com/git[git GitHub organization].
     ++The https://git-scm.com[git-scm.com] and https://git.github.io[git.github.io] websites
     ++are maintained by members of the https://github.com/git[git GitHub organization].
      +
     -+NOTE: Under what conditions does one get added/removed from there? Are all members of the GitHub organization entitled to maintain all repositories there? Who has "Owner" access to the organization?
     ++There are no particuliar criteria for joining or leaving this GitHub organization.
      +
      +== Decision procedures
      +
     -+The decision process for technical changes and the venues for the associated discussions are documented in `Documentation/DecisionProcess`.
     ++The decision process for technical changes and the venues for the associated discussions
     ++are documented in `Documentation/DecisionProcess`.
      +
     -+There is no firm process yet for decisions on policy changes. There is ongoing discussion about adopting a voting process for such
     -+decisions.footnote:[https://lore.kernel.org/git/summit-2026.94e33e9ddf234334.06@ttaylorr.com/T/#m7b0180985c2ea6325078119406d09a4e4f0b9481[Documentation: propose community voting process], Emily Shaffer, 21 Oct 2026]
     -+For now, decisions are taken by the maintainer, who is expected to follow the consensus emerging after a discussion on the mailing list.footnote:[https://lore.kernel.org/git/summit-2026.94e33e9ddf234334.06@ttaylorr.com/[AI contribution policy], Taylor Blau, 6 Oct 2026]
     ++There is no firm process yet for decisions on policy changes. There is ongoing discussion
     ++about adopting a voting process for such
     ++decisions.footnote:[https://lore.kernel.org/git/summit-2026.94e33e9ddf234334.06@ttaylorr.com/T/#m7b0180985c2ea6325078119406d09a4e4f0b9481[Documentation:
     ++propose community voting process], Emily Shaffer, 21 Oct 2026]
     ++For now, decisions are taken by the maintainer, who is expected to follow the consensus
     ++emerging after a discussion on the mailing list.footnote:[https://lore.kernel.org/git/summit-2026.94e33e9ddf234334.06@ttaylorr.com/[AI
     ++contribution policy], Taylor Blau, 6 Oct 2026]
      
       ## Documentation/Makefile ##
      @@ Documentation/Makefile: API_DOCS = $(patsubst %.adoc,%,$(filter-out technical/api-index-skel.adoc techni


 Documentation/Governance.adoc | 114 ++++++++++++++++++++++++++++++++++
 Documentation/Makefile        |   1 +
 2 files changed, 115 insertions(+)
 create mode 100644 Documentation/Governance.adoc

diff --git a/Documentation/Governance.adoc b/Documentation/Governance.adoc
new file mode 100644
index 0000000000..5f3424c75d
--- /dev/null
+++ b/Documentation/Governance.adoc
@@ -0,0 +1,114 @@
+= Governance of the Git project
+
+This document describes the social structures in place in the Git project. It
+intends to be neither prescriptive, nor express a judgment on the merit of
+those existing ways of working.
+
+== Scope
+
+The Git project develops a free and open source distributed version
+control system. The scope of the project covers
+https://git-scm.com/install/source[the git.git repository],
+associated repositories hosted under the
+https://github.com/git[git GitHub organization] and the <git@vger.kernel.org>
+mailing list. Other spaces are considered external to the Git project for the
+purposes of this document. For instance, the Discord and IRC channels used by
+the project are autonomous, managed independently from the roles described here.
+
+== Roles
+
+=== Maintainer
+
+The maintainer is the head of the project.
+Their primary responsibility is to select patches submitted to the mailing
+list and integrate them in the git.git repository, to which they have an
+exclusive write access. The maintainer is Junio C Hamano, who was nominated by
+Linus Torvalds in 2005.footnote:[https://lore.kernel.org/git/Pine.LNX.4.58.0507262004320.3227@g5.osdl.org/[Meet
+the new maintainer], Linus Torvalds, 26 Jul 2005]
+
+When they take a break, the maintainer delegates their responsibilities to
+others. There are no firm plans about what would happen if the current
+maintainer was to retire, but there is interest in preparing for such a
+possibility.footnote:[https://lore.kernel.org/git/ZwAIM6GO3VtoG3ZM@pks.im/[Re:
+the latter half of october, the maintainer goes offline], Patrick Steinhardt,
+4 Oct 2024]
+
+=== Project Leadership Committee
+
+Git is a "member project" of Software Freedom Conservancy (SFC), which serves as
+"fiscal sponsor" for the project, by providing non-profit administrative, financial
+and legal infrastructure.
+The Project Leadership Committee (PLC) liaises between the project and the SFC.
+They coordinate on a
+private mailing list reachable at
+<git@sfconservancy.org>.footnote:plc[https://lore.kernel.org/git/20180816224138.GA15490@sigill.intra.peff.net/[Git
+Project Leadership Committee], Jeff King, 16 Aug 2018] Their responsibilities are:
+
+* to approve project expenses footnote:plc[]
+* to oversee the use of the GIT trademark, following the
+  https://git-scm.com/about/trademark[policy]
+  footnote:[https://lore.kernel.org/git/CAP8UFD3WQ64FuXarugF+CJ_-5sFNBCnqPE0AEBK-Ka78ituKTg%40mail.gmail.com/[Handling
+  the Git trademark], Christian Couder, 13 Sep 2022]
+* to enforce the code of conduct
+  footnote:[https://github.com/git/git/blob/master/CODE_OF_CONDUCT.md[Git Code of Conduct]]
+* to produce an annual report of their activities, sent on the mailing list
+  footnote:[https://lore.kernel.org/git/aNblfuTDdtxLdImC@nand.local/[Git
+  / Software Freedom Conservancy status report (2025)], Taylor Blau, 26 Sep 2025]
+
+The committee consists of at least three members, who currently are:
+
+* Junio C Hamano
+* Christian Couder
+* Ævar Arnfjörð Bjarmason
+* Taylor Blau
+
+Those members are renewed by cooptation after consultation with the community.
+When doing so, the over-representation of an employer in the PLC is
+avoided.footnote:[https://lore.kernel.org/git/20180821020849.GA2527@sigill.intra.peff.net/[Re:
+Git Project Leadership Committee], Jeff King, 20 Aug 2018]
+There are no particular criteria for leaving the PLC.
+footnote:[https://lore.kernel.org/git/xmqqmrrqg7uf.fsf@gitster.g/[Re:
+{startsb}PATCH{endsb} doc: document the current project governance], Junio Hamano, 2 Nov 2026]
+
+=== Security group
+
+The security group triages vulnerability reports sent to the project.
+They do so on the private mailing list <git-security@googlegroups.com>.
+This group also includes people operating widely used git hosting sites and packagers,
+so that they get advance notification of vulnerabilities.footnote:[https://lore.kernel.org/git/xmqqbj9d3y9x.fsf@gitster.g/[A
+note from the maintainer], Junio C Hamano, 1 Oct 2026]
+Joining the group can be requested by sending an email to the group
+itself.footnote:[https://lore.kernel.org/git/xmqq4idtke19.fsf@gitster.g/[Re:
+{startsb}PATCH{endsb} doc: document the current project governance],
+Junio Hamano, 6 Nov 2026]
+
+=== Localization
+
+The localization coordinator coordinates the localization of Git by
+maintaining https://github.com/git-l10n/git-po[git-po].
+They delegate the maintenance of translations in each language to a dedicated
+team.footnote:[https://github.com/git-l10n/git-po/blob/e2f4045fc459872868aad25906ba7bec57ae112d/po/README.md#translation-process-flow[Translation
+Process Flow], Ævar Arnfjörð Bjarmason, 22 May 2022] The current localization
+coordinator is Jiang Xin. The git-po repository is hosted in the
+https://github.com/git-l10n[git-l10n] GitHub organization, where both the
+localization coordinator and project maintainer are owners.
+
+=== Website maintainers
+
+The https://git-scm.com[git-scm.com] and https://git.github.io[git.github.io] websites
+are maintained by members of the https://github.com/git[git GitHub organization].
+
+There are no particuliar criteria for joining or leaving this GitHub organization.
+
+== Decision procedures
+
+The decision process for technical changes and the venues for the associated discussions
+are documented in `Documentation/DecisionProcess`.
+
+There is no firm process yet for decisions on policy changes. There is ongoing discussion
+about adopting a voting process for such
+decisions.footnote:[https://lore.kernel.org/git/summit-2026.94e33e9ddf234334.06@ttaylorr.com/T/#m7b0180985c2ea6325078119406d09a4e4f0b9481[Documentation:
+propose community voting process], Emily Shaffer, 21 Oct 2026]
+For now, decisions are taken by the maintainer, who is expected to follow the consensus
+emerging after a discussion on the mailing list.footnote:[https://lore.kernel.org/git/summit-2026.94e33e9ddf234334.06@ttaylorr.com/[AI
+contribution policy], Taylor Blau, 6 Oct 2026]
diff --git a/Documentation/Makefile b/Documentation/Makefile
index 1747f4a00b..b2b58aa9d0 100644
--- a/Documentation/Makefile
+++ b/Documentation/Makefile
@@ -112,6 +112,7 @@ API_DOCS = $(patsubst %.adoc,%,$(filter-out technical/api-index-skel.adoc techni
 SP_ARTICLES += $(API_DOCS)
 
 TECH_DOCS += BreakingChanges
+TECH_DOCS += Governance
 TECH_DOCS += DecisionMaking
 TECH_DOCS += ReviewingGuidelines
 TECH_DOCS += MyFirstContribution

base-commit: ebdc087dc99d68bb340c282b2ba5f722def28d19
-- 
gitgitgadget
