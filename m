Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7EA606A327
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 17:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EpKAYSpl;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yr6QcRyx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:In-Reply-To:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+ccjw2b+XDvzWPKUfykQlnc5R6/rpNJCBpA55YypkYo=; b=EpKAYSpl8Y70b0YPr67BC0Fjem
	+5MYuwb9g89+gCa11j7t8R7LKv4/P1ZHgQSA4yCCt5AMW2g/Hu29xbp5+GvDlVfrk4kCKNIlv42Q2
	l2Pg45VqCD3Xy6SVyvopyWwpqFw37xhskKZ1XWIVQ6JjJy4rg0j0UkQ1adF3Mh5jkYthUSFPqyV6x
	VYLo/sFZmGLODp+xJWSoxsbWk5f0FKIgCWcYiHkZC7aa4SgkW09rOtPevIxGdocu/C+OqjPZxhyDZ
	08LGxaVE/weDC1d9UGV+WfUC0YIHaCIj7lfGJPOV8RkgFpKIWlz6KNKuI+OTHjT1gka8QbN0thaBh
	AJ17Q7VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLm9-0000000Cu6K-04it;
	Wed, 09 Dec 2026 17:48:21 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLm6-0000000Cu4V-0wEX
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 17:48:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796838495;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+ccjw2b+XDvzWPKUfykQlnc5R6/rpNJCBpA55YypkYo=;
	b=Yr6QcRyxonEqQFGIt7AA32EMoJ1EJucG/iuKXlMNBVhzo1H7aOfoclxfbO02sT42eikupw
	uZLM30FTKGHEo6wqSwdneuDFcFwVGjShsezSpiALMDro1YicHtuLfXqgE0FKjbxFGK7UUn
	IFp/+ok9zO0mGELlg1iAlZQccNtdqe8=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-97-sjTDORzfNTudIN42U6soLw-1; Wed, 9 Dec 2026 17:48:14 +0000
X-MC-Unique: sjTDORzfNTudIN42U6soLw-1
X-Mimecast-MFC-AGG-ID: sjTDORzfNTudIN42U6soLw_1796838493
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so12261125e9.2
        for <linux-um@lists.infradead.org>; Wed, 09 Dec 2026 09:48:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838493; x=1797443293;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ccjw2b+XDvzWPKUfykQlnc5R6/rpNJCBpA55YypkYo=;
        b=f08DK7AglCK4ntACnPRbI1BotNSPW5YcNSl4mLG0LWJV8ms5sYIWbnu1VmiLdRW4uf
         eww02Cu0d6OclpCDcq+52+7EcIoGsmv/4SQO7FXlC79MnrJOYnm8/xc4F4CAiHSdVcuo
         ACle/yM2WwsFy/WzTklTHrgvEjWc1SBxsx1yF+dW54h1LKAB9az6SBkrzXoTxy1dE6zw
         oV/Zn+g7aRRjoSjRZ9O6lqNcZ2rXKnzkmjnzsadvDL51nXazztVGDoABPHohZYk0dlO8
         ATsD+r7NuqxyCwxXUZQeQ5Ol/hY9X6pqNuqm8ERb3ZFSBnVIbx7TVJRHcJUhgYBc2Smt
         7xqA==
X-Forwarded-Encrypted: i=1; AL+hErHEe7HYSYWv0eoC9EOpYrS+nzT/VpwdVZEYycWFNtXPCMHZTMbczipfHQ2TCfVb8zbdENHipYXa6g==@lists.infradead.org
X-Gm-Message-State: APuU4Z8VYsuBJyCqOmA7LH7Vy2pEyxtRYGsk6CqoeupKPijWSVwiPVU7
	nBDtsqlOE9BcIv8A3V0olDMzBRdLhPtR/P6acSLBxTO5dAJrq/6WVu/6zbTsedb00ytd4nip+Th
	9sDx7h/lhJa5CU54poJBh7GhQJWZcXD9H0el16n6uzlWHtLHxfLBAnjktfOOhzaS2fg==
X-Gm-Gg: AZFdTZeOjpNvXnCiQncr051v61XQXVXyq2pMxU+GP9yB9ZsUbzABZH+UmtJrTEL4VL5
	SV92TKQhHkAjcZoJ7ZqGJUxymqIWtEVKl2KIqGit0cZHePDxXI4ziJhHUCq3d4VVJwQlQGshbwD
	QZZYs1m+sbpTW7ivDja5mj5Hlh6cprYaFYd+L8swjacheJRPM0aEJ8/CfRW2f0Lx2xWCW/bqHUt
	tWgrW/ky1zol58cTFaylPd7aeLoZcLl9wniG7/XZNXa3DCUtSt4DIEaK5amad0ej86DabrydwmL
	VRipYVvqVH7+EOoGZwtxaKN33Y2JkEHFTXEmC/aZL1Q72kQUDhWFPFzj+/Z/577peSZPmnRbA7E
	hyRTqn0nl2XILdIx43pDceNleaFp0WejqO0ynSOKd
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr67784455e9.18.1796838492670;
        Wed, 09 Dec 2026 09:48:12 -0800 (PST)
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr67784015e9.18.1796838492106;
        Wed, 09 Dec 2026 09:48:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm7201072f8f.26.2026.12.09.09.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:48:11 -0800 (PST)
Date: Wed, 9 Dec 2026 12:48:07 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, virtualization@lists.linux.dev,
	linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Message-ID: <20261209124715-mutt-send-email-mst@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fdb4Dk8PpOu7IJ0Xcm3bn4O3go4amkvruVWm0gfJOtY_1796838493
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_094818_345248_F7F89863 
X-CRM114-Status: GOOD (  30.80  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:12:35PM +0900, Showta Ishizaki wrote:
> Michael's series again, now v13. Patches 1-4 and 7 are his; the others
> are mine. The changes come from Sashiko's review of v12, and from one
> mistake of mine in v12.
> 
> Changes since v12:
> - Patch 1: vector_legacy_rx() no longer frees the skb a second time.
> - Patch 4: the length check compares skb->len rather than pulling two
>   bytes past the checksum field. The transport header is unset when
>   validation fails. has_eth also needs hard_header_len >= ETH_HLEN, and
>   a device without header_ops is validated only when the network header
>   is at offset 0, so bond or team over an IFF_TUN device and SOCK_RAW on
>   ppp or teql get their checksum completed as before. tun counts
>   rx_csum_sw per CPU.
> - Patch 5 is new. A team device takes the type of its first port while
>   it is up; it now waits for senders before the port is enabled, and
>   af_packet holds the RCU read lock from validation until the frame is
>   queued.
> - Patch 6: when the inner checksum has to be completed, the helper says
>   so and skb->encapsulation is cleared. The outer headers are walked
>   once. A packet with two Routing headers that both have segments left
>   is dropped (RFC 8200, 4.1).
> - Patch 7: the sysctl is read-only in a network namespace owned by
>   another user namespace. With v12, root in a user namespace could open
>   it for writing and pass the fd to root in the initial namespace.
>   Whether validation is off is checked once, at the entry points.
> - Patch 8: NSH is skipped only for the checksum check, no longer for the
>   tunnel GSO checks.
> - Patch 9 is new and is a proposal for the first issue Michael listed as
>   open: on the IANA ports of VXLAN and GENEVE, inner_nh_offset is
>   checked against the tunnel header in the packet. Other ports are left
>   as they are.
> - Patch 10 is new and fixes my mistake. A guest with HW_CSUM but no
>   tunnel offload sends IPIP, GRE, VXLAN or GENEVE packets with
>   csum_start at the inner transport header. v12 took these for a
>   mismatch and completed every such checksum at ingress. For packets
>   that are not GSO, one level of encapsulation is now followed.
> 
> Patches 9 and 10 are separate so that either can be dropped. Without
> patch 10, overlay traffic from such guests costs a software checksum per
> packet on the host.
> 
> The second open issue, completing the checksum at input under nf/BPF
> programs that rely on CHECKSUM_PARTIAL, is still open, hence the RFC.


So we can alleviate this a bit by detecting that someone is
looking at the packet and only doing all of these tricks then?

> I ran the checks from v9 to v12 and the new ones on the base, on v12 and
> on v13, in an arm64 VM. The only differences are the ones listed above.
> For the team change, I changed the type of a team 100 times while
> sending frames through it, and saw no failures and no warnings. Each
> patch builds with W=1 and no new warnings; the um vector driver I built
> but did not run.
> 
> Michael S. Tsirkin (5):
>   net: account for ingress-resolved virtio net hdr state
>   um: vector: trim skbs before verifying the header
>   virtio_net: parse tunnel csum_start little-endian
>   net: resolve uncommon partial checksums at ingress
>   net: add a sysctl to opt out of virtio net hdr checksum validation
> 
> Showta Ishizaki (5):
>   team: wait for senders when the device type changes
>   net: virtio: compute the outer checksum of non-GSO tunnel packets
>   virtio_net: validate checksum metadata behind NSH headers
>   virtio_net: check inner_nh_offset against VXLAN and GENEVE headers
>   virtio_net: accept the inner checksum of plain encapsulated packets
> 
>  Documentation/admin-guide/sysctl/net.rst |  19 +
>  arch/um/drivers/vector_kern.c            |   7 +-
>  arch/um/drivers/vector_transports.c      |   4 +-
>  drivers/net/tap.c                        |   4 +-
>  drivers/net/team/team_core.c             |  18 +-
>  drivers/net/tun.c                        |  57 ++-
>  drivers/net/tun_vnet.h                   |   4 +-
>  drivers/net/virtio_net.c                 |   2 +-
>  include/linux/virtio_net.h               | 615 ++++++++++++++++++++++-
>  include/net/netns/core.h                 |   1 +
>  net/core/dev.c                           |   7 +
>  net/core/net_namespace.c                 |   1 +
>  net/core/sysctl_net_core.c               |  60 +++
>  net/packet/af_packet.c                   |  80 ++-
>  14 files changed, 838 insertions(+), 41 deletions(-)
> 
> 
> base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
> -- 
> 2.54.0 (Apple Git-157)

