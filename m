Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796906340;
	b=JejwC7SxByruoQIudIQH0uvw6XNFz0MZaQncZLd6aF0iKpMOhApMNzjP972suSNyho2+
	 ZMBnKq5JvvmMvgSj5+u7Qp1Ey2zEO3b6sZcyszKZMEYC9HGP2zXANj7ErbqGYsV/M3H7p
	 ZnAy8BYIaB3lenRq6DT+T1f1Hct8vPQQtrXrESuAK53fhkPIWTCJ3qebbMIAsEcl/5Luv
	 ENccFmoMzslEH6O75B4X4EkTRcnlRauJon2rwcnphHqhR0lANAMNTMwjB3DDWMVO8yANT
	 ylYGEs1Cs5cpE/3zcwY3g+dUNv5aX6BIs6GF9MYeRuk6PylCEECFX4L7K82ST6nmdPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906340;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=OwuzSblMnKjhFfBaDXqfiQYKwlybIE+a1zpmhleix20=;
	b=fPIEIWHSm42GzvGApYrq7T3Zfy6mjtSp7bMLuhHTA/jKmUj9HiOOhMhSEoNiZdDGijoO
	 jmOOB5P1KBcJsVEnUA21RiF8FPyV9QU6WArLeA+GDQTeS0nUjZD3vE4CCGjkcpvMCJYiW
	 ChPPft/m97co/lZ5wyAsp7rOPoGyA9YNjmjqQjgLMLTdHp0R9L+1lc50Ci18ZLr3rxyHx
	 s4vDfnL5YcP+pfl7XEi76SIiIVuYMP6sMk8eKRCjtf8oeZI9tpatkDNVA5CRQ+/omd0U1
	 CuF60Rt7f1iDC5VOC2PLYOBAxe++kep+1K9Dy1bmxLEyjk3H1foyOpi83VhyEuyxvyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=HOR26c3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466CD606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 12:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=HOR26c3U
ARC-Seal: i=1; a=rsa-sha256; t=1796906326; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HylmaByrNXfBQOBaAoiqy/MM0sS6DkRCQd29CaXuaAQz7pyBRsiuw/ece/eu23kjAfUr/TdzLSLUOmzVjEoPHkr939tRN5k+f0/FjJSinE5MQn/8kxIqsZleb2ZM34KLa9hL9EqvrMrLf9d3RUf8BNLpcBn0Xrws1N0SaTSAzVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796906326; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=OwuzSblMnKjhFfBaDXqfiQYKwlybIE+a1zpmhleix20=; 
	b=jefvEr8bl+m5CDqvYj+YB7qYfghSlcnULP+G0zIVMmmQQAb8V2t/BG1/zRlKdsTUlQqI8GlVW8UCIp4VZDwwssF+wFdmlt+Pbn7AGXlodAzunAi7YiKJuZVOiE7TtKxco6WjyYNbS2zlR5zRFPSf/nO3UkDwDu6SC3E0kb8O6dc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=HOR26c3U0YLibgO6a2SooPWGj4O10zLRBTpTBmsjP8Rjb1ZKdVL3DAwvTruLON3C+JzUyP5A+N/KyYJ+aHSqlg8E5ceFHdoYk6h1aAuWoWJl+OinLp3WY6H6FxrXlb5AUXUukFwD6Ovk2TXCrz39aX1yBDHKE3NvldQGf2vGymo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=OwuzSblMnKjhFfBaDXqfiQYKwlybIE+a1zpmhleix20=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796906324061857.4809682552908;
	Thu, 10 Dec 2026 04:38:44 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: "Eric W. Biederman" <ebiederm@xmission.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, Patrick
 Steinhardt <ps@pks.im>, "brian m . carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v3 4/4] object-file-convert: copy unknown commit headers
 unchanged
In-Reply-To: <87y09yjlew.fsf@email.froward.int.ebiederm.org>
References: <cover.1794932695.git.adrian.ratiu@collabora.com>
 <cover.1795455594.git.adrian.ratiu@collabora.com>
 <366b8c310dcf1f03046cae422e7ac5c0eb618c9d.1795455594.git.adrian.ratiu@collabora.com>
 <8733sddjk9.fsf@email.froward.int.ebiederm.org>
 <874icsg2m2.fsf@collabora.com>
 <87y09yjlew.fsf@email.froward.int.ebiederm.org>
Date: Thu, 10 Dec 2026 14:38:38 +0200
Message-ID: <87pkv99upd.fsf@collabora.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, 09 Dec 2026, "Eric W. Biederman" <ebiederm@xmission.com> wrote:
> Adrian Ratiu <adrian.ratiu@collabora.com> writes:
>> On Fri, 04 Dec 2026, "Eric W. Biederman" <ebiederm@xmission.com> wrote:
>>> I don't understand what the problem is with the behavior that was
>>> deliberately added in commit 08a45903cb32 ("object-file-convert: convert
>>> commits that embed signed tags").
>>
>> Taking a step back, I'll try to keep this as short & sweet as I can. :)
>>
>> Jujutsu can use a Git repo as its backend and
>
> Do the Jujutsu developers see Jujutsu as extending the git model or do
> they see Jujutsu as simply using git to store Jujutsu's objects?
>
> If git is simply an object store being used I sense is that anything Jujutsu
> specific should be in commit body (like a Singed-off-by tag) not in the
> git headers.  AKA the bug would be in Jujutsu not in git.

I can't speak for the jj developers and this has already been debated at
length with no clear resolution, e.g. [1], so I'd really like to avoid
repeating that debate: I only want to fix the existing breakages in the
released tools, because more people will stumble upon the bugs.

The philosophical and design decisions can come at a later date (if
they ever come, btw I have no horse in that race), at which point we can
just update the check again, if necessary.

To answer your question:

It does both. IMO, de facto, it's an extension due to these headers.

Most of the jj metadata is kept outside Git, in .jj/repo/store, and only
some small data which travels with commits is written in them:

1. change-ids are shared across push/fetch. JJ, Gerrit and GitButler
agreed on the format among themselves and it's shipping in releases. [1]

2. jj:trees and jj:conflict-labels appear only on commits with
unresolved conflicts, which "jj git push" refuses to push by
default. These are not meant to be shared with other tools.

So for my purpose, finding a fix for change-id is enough. I think the
proposed v4 is the best approach I've seen up to now

[1] https://lore.kernel.org/git/CAESOdVAspxUJKGAA58i0tvks4ZOfoGf1Aa5gPr0FXzdcywqUUw@mail.gmail.com/

>
>
> If the goal is for Jujutsu to extend the git object model the checks
> failing the conversion are working exactly as intended (bringing it to
> everyone's attention without causing any data corruption).
>
> Everything below assumes that goal is for Jujutsu to extend the git
> object model.
>
> The point of conversion is to allow repositories working with different
> object-id's to interoperate.  AKA a sha256 repository should be able to
> talk to a sha1 repository.  At some point the corresponding sha1 or
> sha256 id's need to be computed but that can be done at anytime with
> just the knowledge of the repositories native ids.  In particular a
> sha256 client should work fine with a sha1 server.  This removes the
> need for everyone to upgrade in lockstep.
>
> It does create some odd looking cases where you have a nodes in a sha1
> tree on a server whose sha256 object id's are cryptographically signed.
>
>
> I presume a Jujitsu sha256 repository will write jj:trees using sha256
> and a Jujutsu sha1 repository will write jj:trees using sha1.
>
> If the jj:trees header is not converted git will compute the wrong hash
> and jj using the other hash will not be able to use the converted
> object.  Interoperability will be broken.  It does not matter that git
> does not use the header the header using the wrong object id keeps
> things from working.

I agree and that's why v4 doesn't copy jj:trees unchanged, because it
breaks interop. :)

> If there was an easy way to look at a header and to see if it definitely
> does not need conversion I would say yes let's explore that.  Between
> cryptographic signatures and random headers I don't see an easy
> meaningful way to do that.

Right, the check in v4 can't say "definitively", because abbreviated or
encoded IDs still get through, but it refuses everything Git refuses
today that holds a full object ID and also makes both conversion paths
agree.

>
> So I really think convert_commit_object needs to know about "jj:trees"
> and "change-id".

change-id doesn't need conversion, because it's not an object ID and
should be identical in both formats. Also in v4, jj:trees stays refused,
as above. Until then nothing is corrupted and these commits rarely leave
the local repo (change-id is the widespread breakage).

>
>
>> starting with jj v0.30, it
>> records its own change ID in every commit it writes by default, as an
>> extra header after "committer":
>>
>>     change-id <32 characters from jj's k-z alphabet>
>>
>> (jj's change ID is not an object ID and doesn't refer to anything in the
>> object store, it's just a random 16-byte value written in reverse hex,
>> that stays the same when jj rewrites a commit.)
>>
>> While testing sha1-sha256 interop between Git, Gitoxide and jj, I found
>> that none of these commits can be converted in a repository with
>> extensions.compatObjectFormat enabled:
>>
>> 1. git fetch of a jj commit fails: "Failed to convert object from sha256
>>    to sha1" and "unpack-objects failed". So does git hash-object -w.
>>
>> 2. git commit --amend on such a commit succeeds: commit_tree_extended()
>>    converts the extra headers with convert_commit_extra_headers(),
>>    which copies unknown headers. It records a compat ID for the new
>>    commit, but reading that compat ID back fails with the same error.
>
> Interesting.  I think the mistake in that case is I did not realize
> anyone could inject a header a problematic header through that path
> so I did not check.  It looks like convert_commit_extra_headers could
> use an update to do that.

Yes, that's what v4 5/5 does convert_commit_extra_headers() now runs the
same check as convert_commit_object(), so both paths give the same
compat object or both fail.

>> Here is an example reproducer with jj v0.47.1 and git 2.56.1:
>>
>>     # A SHA-256 repo with SHA-1 compat IDs
>>     git init -q --object-format=sha256 compat
>>     git -C compat config extensions.compatObjectFormat sha1
>>     git -C compat commit -q --allow-empty -m base
>>
>>     # A jj commit on top of it, in a clone without compat
>>     git clone -q compat plain
>>     (cd plain && jj git init --colocate && jj commit -m 'made by jj')
>>     git -C plain cat-file commit HEAD | grep change-id
>>     # change-id xlzosozsspsklvyrmyztsvykqvkpuyky
>>
>>     # 1. Pulling it fails
>>     git -C compat pull -q ../plain HEAD
>>     # fatal: Failed to convert object from sha256 to sha1
>>     # fatal: unpack-objects failed
>>
>>     # 2. index-pack converts nothing, so this pull works. The amend
>>     #    then records a compat ID that can't be read back.
>>     git -C compat -c fetch.unpackLimit=1 pull -q ../plain HEAD
>>     git -C compat commit -q --amend --allow-empty -m amended
>>     c=$(git -C compat rev-parse --output-object-format=sha1 HEAD)
>>     git -C compat cat-file -p $c
>>     # fatal: Failed to convert object from sha256 to sha1
>>
>> With this series the above works without errors.
>
> But you are not testing interoperability of sha1 and sha256 trees.

Right, the reproducer only shows the inconsistency. The t1016 tests in
v4 check it across formats: the same commit with an unknown header is
written in both the sha1 and sha256 repos, and each ID must map to the
other.

>>> My sense is that deliberately failing is better than generating a
>>> garbage commit.  I think that should definitely be the default.
>>
>> I agree that failing is better than writing garbage, but today Git does
>> both: git commit records a compat ID for such a commit, and
>> convert_commit_object() then refuses to produce the commit behind it.
>>
>> You're right, though, that this patch lets more commands accept such a
>> commit silently (fetch, hash-object, reading by compat ID), where today
>> they fail loudly.
>>
>>> Fundamentally the code must be updated whenever someone adds a new
>>> header that adds additional object ids.
>>>
>>> For me the question is how does the code reasonably detect new headers
>>> with object ids and fail those while allowing the other non-problematic
>>> cases to work.
>>>
>>> The paths I see are whitelisting all headers.  Or having something that
>>> scans the unknown like and causes the conversion to fail if it includes
>>> anything that looks like an object id.
>>
>> A whitelist would make Git decide which tools may add headers, which
>> Patrick argued against in v1 [1]. He was also skeptical of recognizing
>> IDs automatically, but that was about converting them, here we'd only
>> refuse them.
>
> For any code path that needs conversion it simply can not be done
> without an agreement on what the header means, and in particular if
> without knowing if the header needs conversion.
>
> I am fine with not checking on the non-conversion paths (which will
> continue to keep git from being a gate-keeper).

Agreed, v4 only checks when converting: in convert_commit_object()
and in commit_tree_extended(), only when compatObjectFormat is set.

>> I don't have a strong opinion on this and am willing to follow any
>> guidance/consensus. A scan would be a good solution for me personally,
>> since in jj the change IDs use letters k-z and never look like hex
>> object IDs, while commits with conflicts would continue to be refused.
>>
>> So in v4 I could keep failing on unknown headers, but only on those that
>> look like they hold an object ID, and copy the rest. Both
>> convert_commit_object() and convert_commit_extra_headers() would use the
>> same check, so the two paths can't disagree again.
>>
>> Would that work for you? I'm open to other suggestions.
>
> Looking at your [PATCH v4 5/5] where you introduce
> check_commit_header_copyable I think that is a good start.
>
> This allows the future conversation to be about how to extend
> check_commit_header_copyable.  I want to bikeshed a bit on
> it's name and it's true/false handling but the basic concept
> is sound.

Thanks, glad the direction works for you and also happy to address any
feedback on that patch, just leave a comment there if you want me to
change the name or signature, it's easier for others to follow us there.

>
> An option for that future extension is a naming convention for
> extra header names that indicates if it needs to be known.  Perhaps
> a prefix of "text-" to say that a header would not need conversion.
>
> As you have described it there needs to be code to convert "jj:trees".

Converting jj:trees is doable, though it's not as urgent as change-id
which breaks every jj commit in a compat repo, so it could be done in 
a follow-up series.

Just let me know on the v4 thread if you want me to tackle this in v5.

>>> How do we prevent creating a corrupt git archive?  If there are such
>>> headers the converted archive will be corrupt when the non-converted
>>> archive is fine.
>>
>> For the headers Git knows, the converted graph is complete and fsck is
>> happy. Unknown headers that hold full object IDs would be refused by the
>> check above instead of being copied. Abbreviated or otherwise encoded
>> IDs would still get through so the check can't prevent every case.
>
> I agree that abbreviated commits are not something to worry about.  At
> the same time I don't think any of git's internal data structures should
> use abbreviated commits.
>
> I just want to make clear that git fsck being happy is not sufficient.
>
> It needs to be possible to convert an entire repository from one
> object-id to another and have everything remain working.  Including
> transferring objects from one repository to another.  A compat
> repository in the middle is not necessary.  That is just the easiest
> way to make it happen.
>
> Which means that to my understanding that cases like "jj:tags" need to be
> converted.

Ack and agreed that fsck is not enough: in v4, a commit with change-id
converts both ways and its change-id is the same in both formats, so
converting a whole repo or moving objects between repos works.

Commits with jj:trees still block it, as they do today in v4. jj also
doesn't write a "jj:tags" header, only jj:trees and jj:conflict-labels.

>
>> To fully prevent it, Git needs to know which headers hold object
>> IDs. Patrick suggested a well-known header prefix for them,
>> e.g. "x-obj-foo <oid>" [1], which would also let Git convert them.
>>
>> I think that's the correct long-term fix, but it's outside the scope for
>> this series.
>
> It is in scope of the conversation.
>
> By the end I expect we will want to special case a few headers and at
> the same time introduce conventions for detecting headers that won't
> need conversion in the future.
>
> This is somewhat important as we are at a point where it may be
> reasonable to start the conversation of what happens after sha256.

Fair enough and I'm happy to participate in that discussion.

Would you be OK with landing these fixes first and then starting a
separate thread so the jj users with compatObjectFormat aren't blocked
on the longer discussion?

As I mentioned at the start of this message, my purpouse with this
series is to fix the existing immediate breakages, not to solve the
wider design issues.

Thank you,
Adrian
