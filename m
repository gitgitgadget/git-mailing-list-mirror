Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.66.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216815;
	b=kV4KS9ZPpZPtykfv7YmPoD/OrqQpsYoVox8DGvVSvgsfbuew/12WgelT1GA9OhTUyiLw
	 sc8+P9yE62apRwF9ipCbBvecJ4cv1uDXUvO/2McbET7SGPiL+QTLbJmrEarvwxrXeDPvi
	 0Ncr5CPnoRe8QiDbyJWjuCWmsFO3OmF3onsd1LJFze0zIVZXMR2U6lvsKD3rGAuWIQ8kx
	 FybG5Aj4EyQX2OI30jEUy7KBnW4vUUHA9i8G70hGEWoFL+pQ2PU94UgFTx8yGekh8A7BW
	 B9LLaahInp4N3loPAX5kT1kov2KbMryzbmZp3LrPevsg8v08r8yLDAUjzTmUUeCymQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216815;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=1LsKO0ZA/xDL0BXex2AG3GddbI8BEHKSjlE35OK4owY=;
	b=qha40ywJX9vs1IFTi8fH3af/kagardCkePSynlrCtAzJ8sXq+aqSQO0TyFpvuKi4inb4
	 Widq1fS7KRSasPDmPdXnaLALam9dex8G++dlsRMBdjMXgkv19VgWEj8llCMH6gTmgfDve
	 5WCtBC5ahoQWz9bspyeZnCzK2KWP/jMqZ8xHJJCs3NddeXNxt02SpLo2R2f8Paf4h0gga
	 fvjy/ks3uYRGpG6TD2MZynExHxz4cFkiZIH7DkDp3Yzvio44O1t3Kl/YdmTH2vspXy8l+
	 1OnqnYmBWKn9J+jp92KVP3tA8w3mCEmDr8WbwAVLXXPomwOshaM491Ykc0ondaJ4O1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nathanm.com;
	spf=pass smtp.mailfrom=nathanm.com;
	dkim=pass header.d=nathanm.com header.i=@nathanm.com header.a=rsa-sha256 header.s=sig1 header.b="OqeVT/nP";
	arc=none smtp.remote-ip=57.103.66.93
Received: from outbound.pv.icloud.com (pv-2003i-snip4-11.eps.apple.com [57.103.66.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A466606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A466606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nathanm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nathanm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nathanm.com header.i=@nathanm.com header.a=rsa-sha256 header.s=sig1 header.b=OqeVT/nP
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPS id 7C88D18000B8;
	Mon, 14 Dec 2026 02:53:32 +0000 (UTC)
X-ICL-RepId: 01a27278-3d0e-71ba-b057-b1e6c9923c1b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nathanm.com; s=sig1; t=1797216814; x=1828752814; bh=1LsKO0ZA/xDL0BXex2AG3GddbI8BEHKSjlE35OK4owY=; h=From:Content-Type:Mime-Version:Subject:Message-Id:Date:To:x-icloud-hme; b=OqeVT/nPqVJ0aKW9B2P5BN22FPWIMGpmGA/i4jscdJ3wTXapYJ6xVhljfA5kWDTwdiNuSvHxQ4qJHU/QB3EHULvvYFFaOXYCrMwUpxZ72I46OEtIb/EpQcvcO+MPy5wTz4seBwAP9xPYpah5sh9BafRT+eA/LXfXP+r+8PGYKN1hxBtN7YTxOkH1aDipQWGCWukHixX2M88kvqPRjsXSTgU/mef69IyipRMdBY9+K8tl5z/PvUkV8d1ZjgxV2+JuhtmUtAL3jFeWJfwwtQ8pKN49evstznzrQClQtwQJu4Peu/eE+j6V/9DgRZP1ErYGeE9+rdgtQbdMBsBsEoSpyQ==
mail-alias-created-date: 1295373208000
Received: from smtpclient.apple (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-7 (Postfix) with ESMTPSA id 4056C1800100;
	Mon, 14 Dec 2026 02:53:31 +0000 (UTC)
From: Nathan Moin Vaziri <nathan@nathanm.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: index-pack --promisor copies the same local objects again on every
 fetch
Message-Id: <297D9DF7-9457-4970-AAF1-6DBE9B33045D@nathanm.com>
Date: Sun, 13 Dec 2026 18:53:13 -0800
Cc: Jonathan Tan <jonathantanmy@google.com>
To: git@vger.kernel.org
X-Mailer: Apple Mail (2.3901.100.1.1.12)
X-Proofpoint-ORIG-GUID: IbsUY_TbovQxo8EOZeOiJWuITvYojLtO
X-Proofpoint-GUID: IbsUY_TbovQxo8EOZeOiJWuITvYojLtO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxMCBTYWx0ZWRfX9+BQIM/fb+Zd
 bRfjYVUxYW4bxdnB5lQLSPx3/FanL1x/QotgCtpo4mq+VVle25H8/MoZcA0DlD6Nesx7vBYGPI1
 /VGsxAB1Q/RZ1ekAzSvFlR7MOHJq4OWltgt0t1DYK77OYm2GKN02XAB7cvyKRIyVpeVuBVbbipm
 LbsW6Xq6Qmz79P4jGxOKWatHc56rwqEAZUzlhWuN15yltSxKuO1FuGfgyslZQZfHRn3hEQwtkdB
 Voco02kvW2XrhBU+DBqWJXZLZMg5kkeo6QesYJeEs73ICnuzSj7UKLFio+n/IqhRbHGcHGcMK5Q
 wJjMja5/9fTqDXXkcfXUZqrNcTTMO9nW0SuWfdCYFcKurXWGAobkraAtIDQtZ0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxMCBTYWx0ZWRfX+rwUAO6J5jfc
 2Xfsl0PD5v90JWBKWrYclwNjUHNgaHOSwWqRNlT8rX4hc/L8Jy6SRENoA3QscWu4dQkqP6lVkWo
 RyrTA7GdOzHD8suPeqGW4Thm8JQWxhg=
X-Authority-Info-Out: v=2.4 cv=UMNIjyfy c=1 sm=1 tr=0 ts=6b1f5a2c
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22 a=VupnsMXDhQxG10AbYyM7:22
 a=A1X0JdhQAAAA:8 a=wMBPBxAI1fAnLxAAAkYA:9 a=CjuIK1q_8ugA:10
X-JNJ: AAAAAAABBM9hPBzlrkqq/DpVDSy2mElmipW8hcA10LsdkQZ+8HAtaekSWb/NJLYD22hALd
 KXVGGlM33eN3j3BWGq5W98Eu73Xq+EvnWy/VQaBsIlJ6vHQRoyqAGDpbGghIwed+XMUSWK
 TwYuIqwb+4JOyWKlJLqyYu5qLlCV537jY+9H6k/VkZ9puiGUOwbDxYRfHQofblgOKsxJt+
 UKICcbQZT4DgbBRAz/D9baOlVBjsZH6V8Y8rZkJVYKqdg2aAK4rsW3lA89Htn37Pe0xMq6
 PX/vw3m97c3KSWIn6raT+6ccavKcJcwUkalV4+zBya+oEaqt+PJfUqfURIc53dlqIsXO57
 JbttcBTvggJ/ah+XpWsvAdds29xILKMBzu3sDdS8bZRgwatNMsDX5DQ4svgioQzdzHZP8S
 cGecJdAqMG+itOzQCut7uJYmIHBYH1cNvoic+cJPerSeWvlPf8e5Bc5khV3T2D1Q+s6Y6D
 hvMubn35qdUUXJCFpiG66Yv+7FlA7H48HIaCHbubuuKU5YxT+tQX1liKplp9nsuTxtU8rk
 Pmygro1yByh1EqxRHlAjkofKXFMhDGEeexLUL7L/NGmt6l/t57x9jqgolj7Mzhb5WxE40p
 RmtAtDJHqZ7wTO0USH9nEfJClCBjfEvX3NQI1iXpmHFgMqNab0X6U+6EeMVI67jB9u/Phr
 Q+MWMzkJHAGQZiDUvLYC6eF5LTbkspVDeCmf2cotRnE7L7mI/Uxu9h5G8k8mH8e7nWje3Z
 k9ZhIutp1G7fBtwKiSUYf3yO1E3kKfvphHjWtCgaXu4AaMhWm+JuZJ5M9/HpGM8Ver9gaj
 nU8iOZrkvAd48HR8CL7WaIdzsGI4SsdH3K2taml3fjws3FWGHZREEcrT+nblrGHRlfY3Z4
 BqKm6y6ybeE6FBSTz2QBerSgYRx6BFB2iV70KFZoB0E8yp136hHhg6jcpKJkHLIoyFKpk5
 QRFe7EvBl/P4R4KULUqxU3zLjRmQp0anrIZOPsSmB4klgdNg5STsr8WTNRJjV3u6diLMBK
 bm0YaxgXM1ET9J0L9XemfzvhO35BmLjwQJmqjAdnaha0hwCM6YJDIR2fxLw6JBT1H8Rioa
 bDafd1kz4cV6Y1RL/d0nAOEcz7jxQUM6vrn0xH8E1OVtLInIHqZjwdSZ/F4lt+FSaXIxBT
 AVIs+0xiX2Ic6wd4Wf6YGs5xKw4/BcJQ4AbIQnTfwco2yH+8YISqqXfaAS997loe+hxw/l
 S5cGM1UCM+cE7SYQtk3W5YLAvTUfrL4HWKO98z+8e74AnXpTzYWwFCgZm10i9g==


> Hi,
> 
> I have a blob:none partial clone of a repo that holds simulation
> output, about 124k files at the tip and 4 GB when fully packed. In
> about a day its .git/objects grew to 115 GB. It had 128 packs, 124 of
> them promisor packs, and most objects were stored 29 times. Most
> fetches left another ~3.9 GB promisor pack holding the same ~10k trees
> and ~89k blobs, which is roughly the whole tip tree.
> 
> The extra packs come from repack_local_links() in index-pack, added in
> c08589efdc (index-pack: repack local links into promisor packs,
> 2024-11-01). For each outgoing link it looks up one copy of the object
> and repacks it if that copy isn't in a promisor pack. The walk in
> pack-objects --exclude-promisor-objects-best-effort uses the same
> check. Neither looks at whether a promisor copy exists elsewhere.
> 
> Lookups go to the multi-pack-index before any other pack. When the midx
> covers a non-promisor pack that has these objects, that copy is what
> gets found every time. The promisor copy written by the previous fetch
> isn't in the midx, so it never counts, and every fetch copies the whole
> closure again.
> 
> In my repo the midx was written a few seconds after a fetch, so I think
> it came from the auto maintenance that fetch started. A lot of the
> history there was committed locally and pushed, which is why so much of
> the tip tree was in a non-promisor pack.
> 
> The commit message expected these duplicates to be small and to go
> away at the next gc. Here they came back on every fetch. A full
> "git repack -a -d" took the repo from 115 GB to 4 GB, and the next
> fetch after that was normal.
> 
> This script reproduces it with 2.56.0. It makes a local commit in a
> partial clone, packs it with --write-midx, and then fetches six
> upstream commits that each change a different subdirectory. Every
> fetch adds another copy of a blob that none of them touch.
> 
> #!/bin/sh
> # Fetching into a blob:none partial clone copies local objects into a
> # new promisor pack. While a multi-pack-index covers the non-promisor
> # pack that holds them, every fetch copies them again.
> #
> # usage: sh repro.sh [--no-midx]
> set -e
> 
> midx=1
> test "$1" = "--no-midx" && midx=
> 
> T=$(mktemp -d "${TMPDIR:-/tmp}/promisor-dup.XXXXXX")
> cd "$T"
> g() {
> 	git -c user.name=t -c user.email=t@example.com \
> 		-c init.defaultBranch=main "$@"
> }
> 
> g init -q --bare server.git
> g -C server.git config uploadpack.allowFilter true
> g -C server.git config uploadpack.allowAnySHA1InWant true
> 
> g init -q work
> echo base >work/README
> g -C work add README
> g -C work commit -q -m base
> g -C work push -q "file://$T/server.git" main
> 
> g clone -q --filter=blob:none "file://$T/server.git" client
> g -C client config maintenance.auto false
> 
> # A local commit in the partial clone; its trees and blobs are
> # non-promisor objects.
> for d in 1 2 3 4 5 6 7 8; do
> 	mkdir -p "client/data/s$d"
> 	for f in 1 2 3 4 5; do
> 		echo "s$d f$f" >"client/data/s$d/f$f"
> 	done
> done
> g -C client add data
> g -C client commit -q -m "local data"
> g -C client push -q origin main
> 
> # Pack them into a non-promisor pack covered by a multi-pack-index,
> # like geometric maintenance (repack --write-midx) does.
> if test -n "$midx"; then
> 	g -C client repack -q -d --write-midx
> else
> 	g -C client repack -q -d
> fi
> 
> blob=$(g -C client rev-parse HEAD:data/s8/f1)
> count() {
> 	n=0
> 	for i in client/.git/objects/pack/*.idx; do
> 		g show-index --object-format=sha1 <"$i" |
> 			grep -q "$blob" && n=$((n + 1))
> 	done
> 	echo "$n"
> }
> 
> g -C work pull -q "file://$T/server.git" main
> echo "before fetches: copies of data/s8/f1 = $(count)"
> for round in 1 2 3 4 5 6; do
> 	# Upstream changes a different subdirectory each round.
> 	echo "round $round" >>"work/data/s$round/f1"
> 	g -C work commit -q -a -m "round $round"
> 	g -C work push -q "file://$T/server.git" main
> 	g -C client fetch -q origin
> 	packs=$(ls client/.git/objects/pack/*.pack | wc -l | tr -d ' ')
> 	echo "after fetch $round: packs = $packs," \
> 		"copies of data/s8/f1 = $(count)"
> done
> git --version
> echo "repo left in $T"
> 
> It prints:
> 
>   before fetches: copies of data/s8/f1 = 1
>   after fetch 1: packs = 5, copies of data/s8/f1 = 2
>   after fetch 2: packs = 7, copies of data/s8/f1 = 3
>   after fetch 3: packs = 9, copies of data/s8/f1 = 4
>   after fetch 4: packs = 11, copies of data/s8/f1 = 5
>   after fetch 5: packs = 13, copies of data/s8/f1 = 6
>   after fetch 6: packs = 15, copies of data/s8/f1 = 7
> 
> With --no-midx it packs with a plain "repack -d" instead. Then the
> first fetch makes one copy and later ones make none, because the newest
> pack is searched first and that is the promisor copy.
> 
> I haven't built master, but repack_local_links(),
> is_not_in_promisor_pack_obj() and find_pack_entry() in
> odb/source-packed.c look the same there.
> 
> Would it make sense to treat an object as a promisor object when any
> pack holding it is a promisor pack, rather than going by whichever copy
> is found first?
> 
> git version 2.56.0, macOS 27.0.1, arm64
> 
> Thanks,
> Nathan


