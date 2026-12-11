Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BBE606A31D
	for <linux-um@archiver.kernel.org>; Fri, 11 Dec 2026 15:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UWFc/QoT;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bJnK0Bw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DUL0wWQJjExFyAaaGgJ1oDq56tKuOyc3K4NoxDONJ3w=; b=UWFc/QoTcRsRL7
	qQRMgipSCp3ENK2YQdSZBHKV6I4lD8DEZuOxhQsOASZjiaPW1QXXZo5a27PWLngrCN/6WywvaCYOg
	AZWTwC2A12w8S4DzRh6NBh6APAsDImasuguLaXgEB3svxV7MVVo/+/WSUkBr3Jn3nPMFJOKG7pxWI
	1hyvxl4PYWWqBSydbeEpLJCPv6YfcH4vUNr2Ljp9oMi7OLSekASWI1avOFBD8LUS2eK3fVW9W5gZW
	RiJO49rXJKk6iLn1Hgh3ekvF6tPtbjSFNXyRweEs0bXwvO9Z8hico/u0sqKX7965wqLaoxxJiu0H1
	1k1xn2KZIV7DsLmQay9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2dH-00000001AxJ-2aNL;
	Fri, 11 Dec 2026 15:34:03 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2dE-00000001AtQ-3hvq
	for linux-um@lists.infradead.org;
	Fri, 11 Dec 2026 15:34:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=DUL0wWQJjExFyAaaGgJ1oDq56tKuOyc3K4NoxDONJ3w=;
	b=bJnK0Bw/hIaMdhTRZyO1q21MutlMeR+zV5BOnLAOPp2lwXipCKIYAQ+AUkbayU
	s8+/jpC/LcsvM2xB36dVuFqITQVicEKyPr2IvVWn+AUWGAw6HLp47PBaZz1d2oYf
	yhFGhrTvRDncZ3/Ll1uGXRXmE2Z5EPnUWsmusJBcuwypI=
From: Forest Huang <foresthhys@163.com>
To: Richard Weinberger <richard@nod.at>
Cc: Anton Ivanov <anton.ivanov@cambridgegreys.com>
Cc: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-um@lists.infradead.org
Cc: security@kernel.org
Subject: [PATCH v2] um: vector: fix skb release on legacy RX errors
In-Reply-To: <5a523ce1-bfba-4a96-a6be-5fc5ea082211@cambridgegreys.com>
References: <20261209172926.741463-1-foresthhys@163.com>
	<d80bd304-d154-4d41-91d4-9857989a20ca@cambridgegreys.com>
	<0e1c47e1b7757155a244641b110133eb3ba7a55c.camel@sipsolutions.net>
	<5a523ce1-bfba-4a96-a6be-5fc5ea082211@cambridgegreys.com>
Date: Fri, 11 Dec 2026 23:33:29 +0800
Message-ID: <179700320937.1351290.12654020597505815740@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDn77zJFxxrQCkVOA--.33678S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw18Kw1UKF15GrWUWw1xKrg_yoW5JrW5p3
	y8Ars7tw18Ar47Xw4qq3y7ZFWFkan5JFWrWrn8GayfZas5uasxZFyFyryj9FWDKrn3Cr42
	9w4YqFyIy3WkXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07b7cTPUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8QvZ4GscF8uqiwAA3J
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073401_338364_7863A53A 
X-CRM114-Status: GOOD (  11.53  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

um: vector: fix skb release on legacy RX errors

The UML vector legacy receive path allocates an skb before calling
uml_vector_recvmsg(). If receiving a packet fails, that skb is leaked.
The transport-header mismatch path frees the same skb twice, causing a
refcount underflow and a kernel panic with panic_on_warn enabled.

These paths were broken independently. Free the skb on the receive
error path and retain exactly one release on the header mismatch path.
Restore the rx_encaps_errors increment replaced by the duplicate free.

Fixes: d47761db97d3 ("um: Error handling fixes in vector drivers")
Fixes: 7ea2308ccebc ("um: vector: Possible underflow and races fixes")
Acked-by: Anton Ivanov <anton.ivanov@cambridgegreys.com>
Signed-off-by: Forest Huang <foresthhys@163.com>

---

Changes in v2:
- Shorten the commit message and move validation details below the
  separator.
- Add the Fixes tag for the skb leak.
- No functional changes from v1; the patch diff is unchanged.

Testing:
- Tested at d06ce6f1eb5e (v7.4-rc5-103-gd06ce6f1eb5e) with
  GCC 14.2.0 and an out-of-tree build.
- A 68-byte L2TPv3-over-UDP datagram with a mismatched session triggers
  the refcount underflow on the unpatched kernel.
- The patched kernel produces no refcount or net_tx_action warning, and
  the correct-session control is clean.
- The mmsg receive path retains its single free and rx_encaps_errors
  update.
- The PoC exercises the header-mismatch path. The recvmsg() error-path
  release is covered by code inspection.

Original-bug reproducer and logs:
https://gist.github.com/ForestHYS/adaf06582c2903d1c3b0d1687eaf8948

 arch/um/drivers/vector_kern.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
index 021f14780..e338d7d4e 100644
--- a/arch/um/drivers/vector_kern.c
+++ b/arch/um/drivers/vector_kern.c
@@ -870,6 +870,8 @@ static int vector_legacy_rx(struct vector_private *vp)
 	pkt_len = uml_vector_recvmsg(vp->fds->rx_fd, &hdr, 0);
 	if (pkt_len < 0) {
 		vp->in_error = true;
+		if (skb)
+			dev_kfree_skb_irq(skb);
 		return pkt_len;
 	}
 
@@ -881,7 +883,7 @@ static int vector_legacy_rx(struct vector_private *vp)
 				if (header_check < 0) {
 					dev_kfree_skb_irq(skb);
 					vp->dev->stats.rx_dropped++;
-					dev_kfree_skb_irq(skb);
+					vp->estats.rx_encaps_errors++;
 					return 0;
 				}
 				if (header_check > 0) {


