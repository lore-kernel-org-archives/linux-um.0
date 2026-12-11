Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2A3606A31D
	for <linux-um@archiver.kernel.org>; Fri, 11 Dec 2026 16:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=25YjhWZc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MsLqxqVO8RF2loq93cwkp782wq1S3L8TMwqfq2Zy/+A=; b=25YjhWZcsrKMl9
	L5blAN66GTlIM/5LWPW9N98vrVDSYK/tnn4lfoXkQZdxQa5gecR7OO9vI1PzW+OooG2CRehr5G/iS
	ArvDL7WeFRROqtue7oGi1X+pXP1V1NBlChPL2SO3v7E5fojDrXoRkEcaP5zCsDH0scVdbF9Wwm4Yx
	1AudU+9CfwtP1zYhwQQkhPYydGw7Fds0V4/mG+2IzcVIDcvpjG+S83AnZiG2ar1PTxOuWux8Lp3gu
	yz+/QPzvlFLQatwROthD1mPACpDfU+vhB3UG9cSA+VMR4Aeu0jUL5g7eeX6RyrJ3jRCopqSIx9Z2O
	ynWMt7g2XGdulvV3jBvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Is-00000001Hje-2VTE;
	Fri, 11 Dec 2026 16:17:02 +0000
Received: from ns3.kot-begemot.co.uk ([31.70.137.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Ip-00000001Hj0-3jCX
	for linux-um@lists.infradead.org;
	Fri, 11 Dec 2026 16:17:01 +0000
Received: from [192.168.19.6] (helo=jain.kot-begemot.co.uk)
	by ns3.kot-begemot.co.uk with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <anton.ivanov@cambridgegreys.com>)
	id 1xc2gV-00000003gh2-1g2n;
	Fri, 11 Dec 2026 15:37:23 +0000
Received: from [192.168.21.17]
	by jain.kot-begemot.co.uk with esmtp (Exim 4.98.2)
	(envelope-from <anton.ivanov@cambridgegreys.com>)
	id 1xc2I4-00000003TV7-1Z4s;
	Fri, 11 Dec 2026 15:37:22 +0000
Message-ID: <91563b0b-9145-4907-bc2b-296ebb30b266@cambridgegreys.com>
Date: Fri, 11 Dec 2026 15:37:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] um: vector: fix skb release on legacy RX errors
To: Forest Huang <foresthhys@163.com>, Richard Weinberger <richard@nod.at>
Cc: Johannes Berg <johannes@sipsolutions.net>, linux-um@lists.infradead.org,
 security@kernel.org
References: <20261209172926.741463-1-foresthhys@163.com>
 <d80bd304-d154-4d41-91d4-9857989a20ca@cambridgegreys.com>
 <0e1c47e1b7757155a244641b110133eb3ba7a55c.camel@sipsolutions.net>
 <5a523ce1-bfba-4a96-a6be-5fc5ea082211@cambridgegreys.com>
 <179700320937.1351290.12654020597505815740@163.com>
Content-Language: en-US
From: Anton Ivanov <anton.ivanov@cambridgegreys.com>
In-Reply-To: <179700320937.1351290.12654020597505815740@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Score: -1.0
X-Spam-Score: -1.0
X-Clacks-Overhead: GNU Terry Pratchett
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_081659_934603_27696A18 
X-CRM114-Status: GOOD (  20.45  )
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/12/2026 15:33, Forest Huang wrote:
> um: vector: fix skb release on legacy RX errors
> 
> The UML vector legacy receive path allocates an skb before calling
> uml_vector_recvmsg(). If receiving a packet fails, that skb is leaked.
> The transport-header mismatch path frees the same skb twice, causing a
> refcount underflow and a kernel panic with panic_on_warn enabled.
> 
> These paths were broken independently. Free the skb on the receive
> error path and retain exactly one release on the header mismatch path.
> Restore the rx_encaps_errors increment replaced by the duplicate free.
> 
> Fixes: d47761db97d3 ("um: Error handling fixes in vector drivers")
> Fixes: 7ea2308ccebc ("um: vector: Possible underflow and races fixes")
> Acked-by: Anton Ivanov <anton.ivanov@cambridgegreys.com>
> Signed-off-by: Forest Huang <foresthhys@163.com>
> 
> ---
> 
> Changes in v2:
> - Shorten the commit message and move validation details below the
>    separator.
> - Add the Fixes tag for the skb leak.
> - No functional changes from v1; the patch diff is unchanged.
> 
> Testing:
> - Tested at d06ce6f1eb5e (v7.4-rc5-103-gd06ce6f1eb5e) with
>    GCC 14.2.0 and an out-of-tree build.
> - A 68-byte L2TPv3-over-UDP datagram with a mismatched session triggers
>    the refcount underflow on the unpatched kernel.
> - The patched kernel produces no refcount or net_tx_action warning, and
>    the correct-session control is clean.
> - The mmsg receive path retains its single free and rx_encaps_errors
>    update.
> - The PoC exercises the header-mismatch path. The recvmsg() error-path
>    release is covered by code inspection.
> 
> Original-bug reproducer and logs:
> https://gist.github.com/ForestHYS/adaf06582c2903d1c3b0d1687eaf8948
> 
>   arch/um/drivers/vector_kern.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
> index 021f14780..e338d7d4e 100644
> --- a/arch/um/drivers/vector_kern.c
> +++ b/arch/um/drivers/vector_kern.c
> @@ -870,6 +870,8 @@ static int vector_legacy_rx(struct vector_private *vp)
>   	pkt_len = uml_vector_recvmsg(vp->fds->rx_fd, &hdr, 0);
>   	if (pkt_len < 0) {
>   		vp->in_error = true;
> +		if (skb)
> +			dev_kfree_skb_irq(skb);
>   		return pkt_len;
>   	}
>   
> @@ -881,7 +883,7 @@ static int vector_legacy_rx(struct vector_private *vp)
>   				if (header_check < 0) {
>   					dev_kfree_skb_irq(skb);
>   					vp->dev->stats.rx_dropped++;
> -					dev_kfree_skb_irq(skb);
> +					vp->estats.rx_encaps_errors++;
>   					return 0;
>   				}
>   				if (header_check > 0) {
> 
> 
> 

Much better. I am OK with this version.

-- 
Anton R. Ivanov
Cambridgegreys Limited. Registered in England. Company Number 10273661



