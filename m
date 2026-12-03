Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCE4606A322
	for <linux-um@archiver.kernel.org>; Thu,  3 Dec 2026 01:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1B6bLmjf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Content-Type:
	MIME-Version:Message-ID:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7uiTLiZrKx8b7dXoxCABwr62tNZOaAZnIpbqwRhPOEs=; b=1B6bLmjfc9fHMW5ZP0UOVMwYeu
	rkUYrBMo6lL/CGfVoBxV9/VJi3Ss89Mkw7z8chQNgv4UUCq8Q1bUdVoMDCQZN4KNyyXXvwl5mSVRB
	uMjalHgSEKiGuoDheLkHCoECVg7OsCWewJmOSuHJIdgjj7n0HTGydU+jAtEUcFDTidJE/yKsy2lTm
	HOajsvxcw0zLZcnaB24LKmYW5i2gWJ4exbrBPy7iKX8oUmqWI/dgisLgcQb05H+heeQrplqfdBLUm
	ptdSom7V6l4kCi26QhXB0K689gdwv9YqlSsQPxlvaA5D2VmLHOVzxvBMZ5ujF5op/tZ3pokKv2ixV
	f4B7CghA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvn5-0000000D9EK-1kXn;
	Thu, 03 Dec 2026 01:39:19 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvn3-0000000D9Ch-0fEa
	for linux-um@lists.infradead.org;
	Thu, 03 Dec 2026 01:39:18 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id AC1E0C92FC; Thu,  3 Dec 2026 10:39:13 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Chris Arges <carges@cloudflare.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio Pérez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v9 5/6] net: virtio: compute the outer checksum of non-GSO tunnel packets
In-Reply-To: <axB_NPcujvScN_OI@20HS2G4>
References: <20261202.rfcv9.41657.5.zakinko@snowrabbit.org>
	<axB_NPcujvScN_OI@20HS2G4>
Message-ID: <20261203.rfcv9-reply5.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Date: Thu,  3 Dec 2026 10:39:13 +0900 (JST)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_173917_304981_E2AB591E 
X-CRM114-Status: UNSURE (   4.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 15:06:38 -0600, Chris Arges wrote:
> After doing some testing, I found that non-zero Ethernet padding causes
> full-checksum fallback to product incorrect outer UDP checksums. I was able
> to fix my tests with this change:

Thanks -- you're right. I reproduced it: with non-zero Ethernet padding and
the inner checksum completed in software, the outer checksum comes out wrong
on v9, v4 and v6, and your change fixes it. I'll take it as it stands in v10.

Showta

