Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9255606A6AB
	for <linux-um@archiver.kernel.org>; Mon, 28 Dec 2026 14:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A7d/YNk1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=JK1bUxyg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BbH88uPvfvfmYcEYgsWw99e280PbO9SX9Brv1mIXJbE=; b=A7d/YNk1nJYyy29TeUke/GYpbr
	zQCOqqVcYdnb5WMI7zTrQ4enGeHjVb+5MMDkRQn2V0w8GV33tGxKfifEVYRRI/3FAOMk38FYOtKV1
	LdQkYbWm/2+V89V/2g1mAAkIV1FDm6nr/OYIYrY6g7bQoKng4sdzm7n3E8hY/7xnDzXhX/iZQTrRO
	t2ONrOZzzctrXdVxEoaUZxK6Ju6+fuxV85U1M2zW/nVWeImmoCMg7KJQ0kN38pJrPb908jsyK3NFn
	06CJ1ccboi2XFu+ew4PfKVUgeyHZwim7Wg8WOZp7hd7oR46ywRbQFzIPUFQFaiszqsQyZZXJcJcNX
	JEaZKRZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBfl-00000002Rr0-1uly;
	Mon, 28 Dec 2026 14:26:01 +0000
Received: from s3.sipsolutions.net ([2a01:4f8:242:246e::2] helo=sipsolutions.net)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBfj-00000002Rpi-2mC3
	for linux-um@lists.infradead.org;
	Mon, 28 Dec 2026 14:26:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=BbH88uPvfvfmYcEYgsWw99e280PbO9SX9Brv1mIXJbE=;
	t=1798467959; x=1799677559; b=JK1bUxygFhI6vwS/nmbSUiSzUSckUBBHI8i/Sj8a6lLmODC
	lqFw+P2M+9ELfFtTj+B9mJmQIN3HuMPUfd6FdpJew3wyj8TEzA5QLvVWy2gyXmDVcwug+Jqfb/Ery
	1hr/NAhZprK/9v4LO4/xgkfx8AgIsYByY6pufL5Cilz+zfBZvhNKnaaso1V7jYuyD6WuY0Wmv1L+L
	VgfK8zZcvk93onsM+CqsJcEx6Cisw1YLxRXGaosljwMwCVie98iLPALO5gt1BkYXbLejV6x/LM6Dj
	8tLI7fNBIq3jscqNdq2RSt8OGzxURPj5FtPwqsTke2Hsq3BBBHlXWyhdjtTIbDuA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiBfe-0000000CC9s-2Z5Z;
	Mon, 28 Dec 2026 15:25:55 +0100
Message-ID: <b04f9faeca31934955fef2f8fb2dc6260dc29aa7.camel@sipsolutions.net>
Subject: Re: [PATCH 1/3] um: link .lbss/.ldata/.lrodata correctly
From: Johannes Berg <johannes@sipsolutions.net>
To: Thomas =?ISO-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: linux-um@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 15:25:53 +0100
In-Reply-To: <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
References: <20260923153523.987904-5-johannes@sipsolutions.net>
	 <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>
	 <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-malware-bazaar: not-scanned
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_062559_701159_C723FD81 
X-CRM114-Status: UNSURE (   9.23  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-28 at 15:05 +0100, Thomas Wei=C3=9Fschuh wrote:
>=20
> > +++ b/arch/um/include/asm/common.lds.S
> > @@ -11,6 +11,8 @@
> > =20
> >    RO_DATA(4096)
> > =20
> > +  .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }
>=20
> For me this bit has the reverse effect of what the commit message promise=
s.
> String constants end up in this section, not in RO_DATA() above anymore.
> So they are outside of __start_rodata/__end_rodata.
> Which leads to: is_kernel_rodata((unsigned long)"foo") -> false,
> breaks things like kfree_const().

Strange. So before it wasn't even considered _kernel_ for me, maybe it's
just two separate issues? IOW, would you have noticed at all if it was
not considered kernel? But given that it's is_kernel_rodata() it seems
you should have noticed?

johannes

