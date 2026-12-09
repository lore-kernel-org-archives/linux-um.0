Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C68E606A336
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MwgLVojf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ieVu9CgB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gh6ezY/v1MVzth8bU1xwDQtIM1bNRCJ/tRlEpjSu4dM=; b=MwgLVojfpjrrfE
	ZzZQmUG/xtvjhhHEdsJvGFtaNY/vHCaUp9R5oR0GPYog3+BfDkR10z/WB17pzDKQ+4sz14OZAFhbn
	XQbjtr6l80oBFOvGEXLGPjte6q4ZWCmC3zJyk74ha6lomFFDILLeJvU69iA3Gm57GpVcdSLrvvRKf
	8U0Z7oHgF580zCwds/AP2ujyTlJ/PmCBueE6b1eUk221LiReWvl/yzBqGmBiGRHVgKMdyNmoR2gkD
	LW9mcnCx6A+Uzfx1B29XFAK5hPVVP2CK0yKeuICR+oeCvk2QOZZGKP+8m6e6dfyieczAmpA4dfITQ
	WHyG40amgJGJxfau9Wuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEmL-0000000BX7k-3qZB;
	Wed, 09 Dec 2026 10:20:05 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbElo-0000000BX20-2A16
	for linux-um@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:20:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=gh6ezY/v1MVzth8bU1xwDQtIM1bNRCJ/tRlEpjSu4dM=; b=ieVu9CgBaKhHGvOf2lO+niewiR
	dNg4JsL8KB9IiK60KmWBB+TR2coGENb2oSVI03FSnYODNy0u54fKTSEaYS5dOawkYRy/HAyq3j4yA
	3Wq4+J7J6IKd/TRSuSO2zaVybn4A7zlm253s7SFC6n7jshrtCoWt+6aULsA01NkSGJj2LFipuL1aZ
	gKSEQqZDMH5WcqVLAw6QP5k/iF2u0n8wStS8EJ0LGt21rf61BmH0CyUCrwhuwOq2jyzu571MnmKW+
	5JjWBZPeh4yvV9Nuag1BLq3nudh2b7RkDnHgguCUE8HFJqxETmgoHr3eseJxh4pg1EqOqcct43ymF
	LyiVcGUw==;
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by casper.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbElf-00000005knt-1ure
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 10:19:28 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 47D56C9361; Wed,  9 Dec 2026 19:19:04 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Michael S. Tsirkin <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David S. Miller <davem@davemloft.net>,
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
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v13 05/10] team: wait for senders when the device type
 changes
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.5.zakinko@snowrabbit.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_101924_004378_28FF0F53 
X-CRM114-Status: GOOD (  11.10  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A team device changes its type, header_ops and hard_header_len to
those of the first port added to it, while it stays up.  af_packet
decides from them how to validate the virtio net header of a frame,
without a lock: a frame validated as Ethernet could then be sent
through a port of another type that was just added, with its
checksum offsets never checked against what that port parses.

Write the fields with WRITE_ONCE() for the lockless readers, and
synchronize_net() after the change, before the port is enabled.
af_packet holds the RCU read lock from validation until the frame is
queued, so no sender that saw the old type transmits through the new
port.  A bond closes the device across the change, which waits for
senders already.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/net/team/team_core.c | 18 +++++++++++++-----
 net/packet/af_packet.c       |  4 ++--
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index 65ac25e97ae3..277c7146ece5 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -2319,13 +2319,14 @@ static void team_setup_by_port(struct net_device *dev,
 {
 	struct team *team = netdev_priv(dev);
 
+	/* Read without locks by af_packet (packet_vnet_hdr_to_skb()). */
 	if (port_dev->type == ARPHRD_ETHER)
-		dev->header_ops	= team->header_ops_cache;
+		WRITE_ONCE(dev->header_ops, team->header_ops_cache);
 	else
-		dev->header_ops	= port_dev->header_ops ?
-				  &team_header_ops : NULL;
-	dev->type = port_dev->type;
-	dev->hard_header_len = port_dev->hard_header_len;
+		WRITE_ONCE(dev->header_ops, port_dev->header_ops ?
+					    &team_header_ops : NULL);
+	WRITE_ONCE(dev->type, port_dev->type);
+	WRITE_ONCE(dev->hard_header_len, port_dev->hard_header_len);
 	dev->needed_headroom = port_dev->needed_headroom;
 	dev->addr_len = port_dev->addr_len;
 	dev->mtu = port_dev->mtu;
@@ -2364,6 +2365,13 @@ static int team_dev_type_check_change(struct net_device *dev,
 	dev_uc_flush(dev);
 	dev_mc_flush(dev);
 	team_setup_by_port(dev, port_dev);
+	/* The device stays up across the change, unlike a bond, which
+	 * closes it.  af_packet decides how to validate a frame from the
+	 * device type and keeps the RCU read lock until the frame is
+	 * queued: wait for such senders before the port is enabled, so
+	 * that none that saw the old type transmits through it.
+	 */
+	synchronize_net();
 	call_netdevice_notifiers(NETDEV_POST_TYPE_CHANGE, dev);
 	return 0;
 }
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 329fdcc7e4d1..1f4f03cd60a0 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2794,8 +2794,8 @@ static int packet_vnet_hdr_to_skb(struct sk_buff *skb,
 				  const struct virtio_net_hdr *vnet_hdr)
 {
 	const struct net_device *dev = skb->dev;
-	/* Neither RTNL nor RCU is held and team changes both on a live
-	 * device: read each once.
+	/* RTNL is not held, and team changes these on a live device
+	 * (team_setup_by_port()): read each once.
 	 */
 	const struct header_ops *ops = READ_ONCE(dev->header_ops);
 	unsigned short type = READ_ONCE(dev->type);
-- 
2.54.0 (Apple Git-157)


