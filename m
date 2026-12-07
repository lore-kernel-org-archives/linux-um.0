Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5257B606A31C
	for <linux-um@archiver.kernel.org>; Mon,  7 Dec 2026 20:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ut5USU77;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JsQXrZln
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=; b=ut5USU77FsqFTP9dDlujwpqlxs
	GGBsIM8ut6eCLS8lT/E/3celxvoZeI1QrT/xzAVwl2RF5jbZkmEb0CMOSotY4QBX+TJBk94Oyq5pv
	sv2hWm5nITyZlGo07x7Ebatzl6zd2xbww2Y34ralzRCWSH9fv/KfZw5AWHLd7PPKBOoFicuDDzx9Q
	JxM1uW0np6JRLcUVlo1NqJ4Rjl9qreyBIfZpASwHTPoTw2KXmiDgWo7Ha90i/uDt8zTBAFXJdalYd
	LtkJbbdHw0ANry1YvyKoD5MZxkzcXCy2cDaq1Tbaok9ldATxxbAU7I8zHlj9SAqkKNCOBQB3DzwcB
	/upjIqYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf9r-00000007Cbn-3BPa;
	Mon, 07 Dec 2026 20:17:59 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf9o-00000007Cab-3hQA
	for linux-um@lists.infradead.org;
	Mon, 07 Dec 2026 20:17:58 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-6ddef424972so3282912eaf.3
        for <linux-um@lists.infradead.org>; Mon, 07 Dec 2026 12:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796674673; x=1797279473; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=JsQXrZlnCKN/VrtbR4EuDWekLi9pUlPZNX8SitqQAdQaUnvv3QehLgM2ryjLtc8kQ7
         FOFb8O1LeGuWtpcH23Sfy4x8MzILHvE81TCEJCIWQj8ttfczpqX8Jj/tQWUnCn8obxeH
         nkkKu9A5qQnoifOjrPI6Qftuhya5oKdFiB5a506gUdnt5ZEQjED7m97ugtxwZvriYfub
         eH9QDqqGOBFQ2jVuHrBcv1PDfaIfpy0d9uT1OQcW/cDS6bfX2coMMvcIrsqcKW662zEL
         kaC1FVLSmr1mHaqYlIM6zy24y+RM7KLBY9G7o7gEORid2YKl05MpupWUYRFvAWIqi0Vy
         CsBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674673; x=1797279473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=sEXkUFpi13QzeJo6rsh2PIbi26c/hulB/b32syWFb5WvrzywnPIx41Po42j2zOqSXT
         Aer0yBD4JVdVBGG3+vX7u1a42stkIOEA9rrvmn2/URn+CmTMk9rlL1BTifsn9wyrnGOa
         BePPf06DyDAp7ocbuxZi5wisza7Hv9WD8SL2d62TZ4EAhe3wsmWER8MZpuHMMGEc4Tbz
         NsMOIhkT0xlQgKKpqs9L4y7JKfWU1pPikYZOXCL4IblJgHLUM0uHyAyuHzZB25+nnF+6
         tr14CD0N9ak3YHoWP19m7mpY7QvVLUNtfbj9Uh/wEKZEQUZv1b/Zav5x8McF/74tYr3K
         xB3g==
X-Forwarded-Encrypted: i=1; AL+hErE1DLR2M5HDjGTuhqxmrCvVfvLLQTegP+TKNDQz7775ILtrwqRSuGPl4BRioHOoeCtkEF/f6VaiAQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+upuij2LXQs0mJMTAg45bLLhdKAYHxyFIdS+b9lk1a1OxlSgHu
	iUFAOQpxQBy3ntWxXQkmqorhmA7zH3pYWWv3xEepgNvYSKflyhjGfP+ERNHT4vJrSUI=
X-Gm-Gg: AZFdTZdVCWLW8RizlUqLoJs4iYqwdCyriGz1F+8haFuBiExlzlBEq4xcfAt60t1ZXmk
	JKg61AhkHcTIXtNL3KGZVQ1u76tp6BOJ6miLkXCgncTWCXj6q1+hNBq1WmMY6RGC/tGy4jI4IRo
	3rY4oISKD2q4uzOedjVcgHR6luyvoxAoZHf0VrxJa7F4fQZZyoxnSt+CbMMDk9oPAvTVTdWtdFs
	D0hs3zGG2XjEPYFdjTJNVVJUebMgs69vBULbonjARGH0tlvaQhXv1AJx+snwbYPEzD2kL8eLVn7
	jp3Iz92PJYyiBNqMwx+f+fFgm6u29NFGVustOyEc7b3hYyeHxzehBmWB9Ax+gpqhQkCXBDoO2L4
	SzinN3OFcUero/4xz2OVPzWXfzjghkNbsNbUOORCn0t/KEHfR71ItRh2C1ptetQL41c4g2OAnlf
	1VgGdrcYLVy2cQbjhRqUZUGUbzzqINxiK5Iz6Wtcxb3UI8dN2NSXABlbr27/cWmMSst6hdMvPSi
	ryn3FFXSnmPn6ywPB3cIxstwZ+qVlOy5nBt+nq++ReW0JpzYv8EBE65oetqMrQijBAdrXqZt6jk
	1/dhMkKgSoaqPU16v3kkKkprGQAKaRVe
X-Received: by 2002:a05:6820:8917:b0:71a:e4a8:bed3 with SMTP id 006d021491bc7-71bf22c12a8mr7259674eaf.77.1796674672937;
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Received: from 20HS2G4 ([2a09:bac6:bf21:3064::4d2:5e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beee02c30sm10980890eaf.0.2026.12.07.12.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Date: Mon, 7 Dec 2026 14:17:49 -0600
From: Chris Arges <carges@cloudflare.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Paulos Yibelo <habte.yibelo@gmail.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	virtualization@lists.linux.dev, linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Message-ID: <axcTz7ExI5fDrrwi@20HS2G4>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_121756_941749_3F758C34 
X-CRM114-Status: GOOD (  29.16  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 01:34:20, Showta Ishizaki wrote:
> Michael's series again, now v12. Patches 1-4 and 6 are his; patches 5
> and 7 are mine. v11 did not link with CONFIG_PACKET=m, sorry about
> that. The other changes come from Sashiko's review of v11.
> 
> Changes since v11:
> - Rebased on net 6902a2bb708c. 7ea2308ccebc changed the conditions
>   around the two pskb_trim() calls that patch 2 moves.
> - Patch 4: has_eth compares header_ops->parse_protocol with
>   eth_header_parse_protocol(). eth_header_ops is not exported.
> - Patch 4: skb->protocol is put back when validation fails. On an
>   IFF_TUN device, a frame with proto 0 in the packet info header that
>   failed validation went on as ETH_P_IP.
> - Patch 4: af_packet reads dev->header_ops and dev->type once.
> - Patch 4: on a device whose link layer header is not Ethernet,
>   AF_PACKET no longer validates; the checksum is completed and GSO is
>   dropped. On an NBMA ipgre device the sender writes the template the
>   outer IP header is built from, and a frame that validated as IPv4/UDP
>   left as another IP protocol, still CHECKSUM_PARTIAL.
> - Patch 5: with an odd number of bytes between the outer UDP header and
>   the inner transport header, or with padding behind the datagram,
>   lco_csum() gave a wrong outer checksum. The inner checksum is
>   completed then, and the outer one summed in full. A UDP length that
>   does not fit the frame is refused on both paths.
> - Patch 5: with a Routing header in the outer IPv6 header, the
>   pseudo-header takes the final destination from it (RFC 8200, 8.1).
>   Type 2 and segment routing headers are read; a packet with another
>   type is dropped, where it used to leave with a wrong checksum.
> - Patch 6: the netns is read under RCU.
> - Patch 7 is new. The validation dropped GSO packets with NSH in front
>   of the IP header, and tools/testing/selftests/net/nsh_gso.sh sent
>   nothing. It is a separate patch so that it is easy to drop, or to
>   fold into patch 4.
> 
> I replied to Sashiko with what I measured for each finding, and why
> some are left as they are.
> 
> The two issues Michael listed as open in v7 are still open, hence the
> RFC: the inner packet of a tunnel can have a valid header at
> inner_nh_offset that overlaps the real transport header, and completing
> the checksum at input breaks nf/BPF programs that edit the payload and
> rely on CHECKSUM_PARTIAL.
> 
> For the bot that asked on v10 and v11: the issue is not theoretical.
> It was reported by Paulos Yibelo, with more variants from the people
> credited in patch 4. Injecting, through a tap with a virtio_net_hdr, a
> frame whose csum_start and csum_offset point away from the transport
> checksum, a kprobe on __dev_queue_xmit() showed the skb still
> CHECKSUM_PARTIAL with csum_start inside the payload.
> 
> I ran the checks from v9 to v11 and the new ones on the base, on v11
> rebased and on v12, in a VM. Apart from the changes above, the only
> difference between v11 and v12 is that a tagged frame that fails
> validation on a vlan device now leaves with the skb->protocol it has
> without the series. nsh_gso.sh passes with patch 7. The um vector
> driver builds at each patch with W=1; I did not run it.
>

Tested patches on an x86-64 system. This mitigates test-cases I have.
I did not test the UM or little-endian patches, for the others:
Tested-By: Chris Arges <carges@cloudflare.com>

