Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78231606A336
	for <linux-um@archiver.kernel.org>; Wed,  2 Dec 2026 20:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wycgKlTM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckL8gja0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HepaxzHpJwB5oNSpg4vDAcxDLmwC4IiY4odWda+cXWo=; b=wycgKlTMQcWJtbWsv1qIJ/qrr2
	3RTUvYZdi3I3GPUdvjq6LNLNroIPUJtMvQ5dN/M82u/ltSjWLvrO9BXF4MwIGN+9BLL06E9pq+txo
	rYyWQ6f6SIgGqpRQUbYi0luCGgprgxRO3vypYIfAAQfHXyDwANVE5E/cHj8k2z+j0ReaXCVbNheNF
	cR0mf3/VvLPs+s72//rJFQIITcNELSPPeELZaNS7zLi8IGDaRkcgqXU9BjPH9KBhXvLq/ST1+Am7Q
	MuZ45Xh6+COqiP1i4mGmPa3BZPNe1LohL96NrvAauf8l8eTjDgOmJ5agB3O9uMdS83V0NQmYblQBS
	3INppD1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrHY-0000000Cmfu-3iER;
	Wed, 02 Dec 2026 20:50:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrHX-0000000CmfA-1ns9
	for linux-um@lists.infradead.org;
	Wed, 02 Dec 2026 20:50:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5B73446A0;
	Wed,  2 Dec 2026 20:50:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B974E1F00893;
	Wed,  2 Dec 2026 20:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244626;
	bh=HepaxzHpJwB5oNSpg4vDAcxDLmwC4IiY4odWda+cXWo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ckL8gja0ZM5zuxflWCHewA/St4ImlADfmQHizrBYq9SZN1WrmWnA7cLXls1WP2llS
	 1ihjK6wixlXP5Kws/RODk+NwMX9EI+ZmF4ca5akvNaa9vGDhbhFzl/7ve8h3UWzh58
	 gBBHE/PN7Geh6wTOdIPt6yXcIYe95IDqVoh1fF4QHpZ8mk7SIzB5h6CA65AZl9R0ve
	 g/Dlsbui2jAk6Qw3P9RmL6zu7aQv650dV0zJFLnQNK7QEoASAA8X2SGJu7HSqaEKAi
	 pNXXYeK+cbNJyyvPuWBnqL7DDxOBvRR13xBqlr6m9CwLwD7Lipwn+Cj94sT2mJQiaV
	 y+NyGJ7cEe1hA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA663808236;
	Wed,  2 Dec 2026 20:50:26 +0000 (UTC)
Subject: Re: [GIT PULL] uml-fixes-7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261202200544.152873-3-johannes@sipsolutions.net>
References: <20261202200544.152873-3-johannes@sipsolutions.net>
X-PR-Tracked-List-Id: <linux-um.lists.infradead.org>
X-PR-Tracked-Message-Id: <20261202200544.152873-3-johannes@sipsolutions.net>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/uml/linux.git tags/uml-fixes-7.4-rc6
X-PR-Tracked-Commit-Id: 5223181839096ad60d55b98d98497e939247bd0c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
Message-Id: <179624462517.2176063.8679686416847809127.pr-tracker-bot@kernel.org>
Date: Wed, 02 Dec 2026 20:50:25 +0000
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-um@lists.infradead.org, Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>
X-BeenThere: linux-um@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-um.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-um/>
List-Post: <mailto:linux-um@lists.infradead.org>
List-Help: <mailto:linux-um-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-um>,
 <mailto:linux-um-request@lists.infradead.org?subject=subscribe>
Sender: "linux-um" <linux-um-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Wed,  2 Dec 2026 12:04:01 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/uml/linux.git tags/uml-fixes-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

