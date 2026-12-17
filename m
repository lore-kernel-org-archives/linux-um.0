Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC491606A6B5
	for <linux-um@archiver.kernel.org>; Thu, 17 Dec 2026 16:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SqUqhDAQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KtLgOpbls2aj0AOu3cd3CaZ5syK5XKvgSrVx9YKyzAQ=; b=SqUqhDAQdxCKAy
	0iXwTO43XPqyVRS3IbpuBpQXlW5epL042jqLGmNtN3FLm93KM9bc1hAirnMinT40vwRktgVwIu1xb
	CRRfuP5/0GaGE8KIbNgBmYH3QFf9ddVlPhKeOgb6eP3R7o7wEwwFpJYUz36cHK7qCRwPk9Pi8Mnhx
	aHuxNxOQzc55X99nUB1/s2uhq5jc6z+Phtgk3+KTq/KSu3J45Lm6hStffYRgwWIOS9UsnC12iSTlM
	smkxH4VShOu1pCh/Xk12THXyW5SF3aeuacKCyg2jd+EgHY8JamyuoE7Xq5wg1k2oRwS1kpwl5WjI2
	GHvsYo2mk4s8DM2w76VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkT-0000000HSrl-1bnL;
	Thu, 17 Dec 2026 16:54:33 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkI-0000000HShu-1fry
	for linux-um@lists.infradead.org;
	Thu, 17 Dec 2026 16:54:30 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 77D2AC9357; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 06/15] team: flush senders when a port changes how frames start
Date: Fri, 18 Dec 2026 01:54:06 +0900
Message-ID: <20261217165415.20980-7-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085422_804391_5D73A7D2 
X-CRM114-Status: GOOD (  25.96  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A team device takes the type, header_ops and hard_header_len of the
first port added to it, while it stays up.  The next patches make
af_packet decide from them how to validate the virtio net header of a
frame, without RTNL, and for a bond or team also from whether every
port builds an Ethernet header: an IFF_TUN device that TUNSETLINK made
ARPHRD_ETHER has the type and builds none.  af_packet holds the RCU
read lock from there until the frame is queued.  A frame validated as
Ethernet could then be sent through a port that was just added and
carries something else, with its checksum offsets never checked against
what that port parses.

dev_has_eth_header() is the question af_packet asks of a device.

netdev_flush_senders() is for the master, between making the change
visible and letting the port transmit; bonding uses it next.  It waits
for the senders that looked before, and drops what they left in a qdisc
of the master or of a device stacked on it, where the same frames can
sit: the master is not deactivated across the change.  Whatever else
those qdiscs hold goes with them.  A frame taken out of a qdisc just
before the reset is in the next device down when the wait ends, so
there is one pass for each level of devices.

Write the team's fields with WRITE_ONCE() for the lockless readers, and
flush when the type has changed, or when a port of the same type that
builds no Ethernet header has been linked, before the port is enabled.
A port that leaves the answer as it was does not wait.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/net/team/team_core.c | 28 ++++++++++++++++++-----
 include/linux/netdevice.h    | 14 ++++++++++++
 net/core/dev.c               | 43 ++++++++++++++++++++++++++++++++++++
 3 files changed, 79 insertions(+), 6 deletions(-)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index 65ac25e97ae3..65bcc8461caa 100644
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
@@ -2349,8 +2350,17 @@ static int team_dev_type_check_change(struct net_device *dev,
 	char *portname = port_dev->name;
 	int err;
 
-	if (dev->type == port_dev->type)
+	if (dev->type == port_dev->type) {
+		/* A port of the team's type that builds no Ethernet
+		 * header, an IFF_TUN device that TUNSETLINK made
+		 * ARPHRD_ETHER: the type does not change, what af_packet
+		 * takes the team for does.  The port is linked and not
+		 * yet enabled.
+		 */
+		if (dev_has_eth_header(dev) && !dev_has_eth_header(port_dev))
+			netdev_flush_senders(dev);
 		return 0;
+	}
 	if (!list_empty(&team->port_list)) {
 		netdev_err(dev, "Device %s is of different type\n", portname);
 		return -EBUSY;
@@ -2364,6 +2374,12 @@ static int team_dev_type_check_change(struct net_device *dev,
 	dev_uc_flush(dev);
 	dev_mc_flush(dev);
 	team_setup_by_port(dev, port_dev);
+	/* af_packet decides how to validate a frame from the device type
+	 * and keeps the RCU read lock until the frame is queued.  The
+	 * device stays up across the change, unlike a bond, which closes
+	 * it: leave no frame from before it for the port.
+	 */
+	netdev_flush_senders(dev);
 	call_netdevice_notifiers(NETDEV_POST_TYPE_CHANGE, dev);
 	return 0;
 }
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 6c0c38d8884a..0ef84dbbd825 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3600,6 +3600,19 @@ static inline bool dev_has_header(const struct net_device *dev)
 	return dev->header_ops && dev->header_ops->create;
 }
 
+/* Does the device build a link layer header with room for an Ethernet
+ * one?  Its type does not tell: TUNSETLINK can make an IFF_TUN device
+ * ARPHRD_ETHER, and its frames still start with the L3 header.  For
+ * readers without RTNL.
+ */
+static inline bool dev_has_eth_header(const struct net_device *dev)
+{
+	const struct header_ops *ops = READ_ONCE(dev->header_ops);
+
+	return ops && ops->create &&
+	       READ_ONCE(dev->hard_header_len) >= ETH_HLEN;
+}
+
 struct numa_drop_counters {
 	atomic_t	drops0 ____cacheline_aligned_in_smp;
 	atomic_t	drops1 ____cacheline_aligned_in_smp;
@@ -5292,6 +5305,7 @@ int netdev_walk_all_upper_dev_rcu(struct net_device *dev,
 				  int (*fn)(struct net_device *upper_dev,
 					    struct netdev_nested_priv *priv),
 				  struct netdev_nested_priv *priv);
+void netdev_flush_senders(struct net_device *dev);
 
 bool netdev_has_upper_dev_all_rcu(struct net_device *dev,
 				  struct net_device *upper_dev);
diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0a..d45658b90077 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -8585,6 +8585,49 @@ int netdev_walk_all_upper_dev_rcu(struct net_device *dev,
 }
 EXPORT_SYMBOL_GPL(netdev_walk_all_upper_dev_rcu);
 
+static int __netdev_reset_qdiscs(struct net_device *dev,
+				 struct netdev_nested_priv *priv)
+{
+	qdisc_reset_all_tx_gt(dev, 0);
+	return 0;
+}
+
+/**
+ * netdev_flush_senders - wait out the frames sent to a master before a change
+ * @dev: master device
+ *
+ * For a master that stays up while its lower devices change what a sender
+ * takes it for; af_packet reads from them whether its frames start with an
+ * Ethernet header.  A sender decides and transmits in one RCU read side
+ * section, to @dev or to a device stacked on it.  On return the senders
+ * that decided before the call are done, and what they left in a qdisc of
+ * @dev or of a device above it is dropped.  The caller keeps the change
+ * from taking effect on transmits until then.
+ */
+void netdev_flush_senders(struct net_device *dev)
+{
+	struct netdev_nested_priv priv = {};
+	int i;
+
+	ASSERT_RTNL();
+
+	synchronize_net();
+	/* A frame that was dequeued just before its qdisc was reset has
+	 * reached the next device down by the end of the wait.  One pass
+	 * for each level of devices, @dev included, leaves it nowhere
+	 * to be.
+	 */
+	for (i = dev->upper_level; i > 0; i--) {
+		rcu_read_lock();
+		netdev_walk_all_upper_dev_rcu(dev, __netdev_reset_qdiscs,
+					      &priv);
+		rcu_read_unlock();
+		qdisc_reset_all_tx_gt(dev, 0);
+		synchronize_net();
+	}
+}
+EXPORT_SYMBOL_GPL(netdev_flush_senders);
+
 static bool __netdev_has_upper_dev(struct net_device *dev,
 				   struct net_device *upper_dev)
 {
-- 
2.54.0 (Apple Git-157)


