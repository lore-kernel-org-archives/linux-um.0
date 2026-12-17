Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BD5606A6A3
	for <linux-um@archiver.kernel.org>; Thu, 17 Dec 2026 16:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZrPLSxX0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jCTXtqCIbAX88XAXkMuZzZ5Oj+2TXruOSlLxd7PpJPY=; b=ZrPLSxX09XE9l7
	qQ9F7RR79za/6IjC1DkEYvpSMrqNluns6JaUmigOve0CEBngV1XmqIIxw+iJ5PNMbjBqmlwp1v2qd
	QnGdsqSBNpxypsF8qD5T3LvqrVB8Ptfazz1YTQcGtB5ecFb7TX9xN30WOvZupQDYyacB4oki28/37
	Qgp85J7f/fk/qY7wWDt1puHpF5bHgiuzgmBrxRiNng7CX0SONj6UpnDcOUhEH+Qz6k5uib/+0wv58
	yp71TN9IrhsTwrd+P9vUIIWuqC4mCDaoZVrb+eLcG7L/ZXLSk+8Rnnaxy0OSvZ8J+zTNrN6blL6ou
	GmZ4EfB7Qa8dkoeo61EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkT-0000000HSs2-27mm;
	Thu, 17 Dec 2026 16:54:33 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkI-0000000HShr-16Bb
	for linux-um@lists.infradead.org;
	Thu, 17 Dec 2026 16:54:31 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 870F0C9358; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 07/15] bonding: flush senders when a slave changes how frames start
Date: Fri, 18 Dec 2026 01:54:07 +0900
Message-ID: <20261217165415.20980-8-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085422_549564_19BB5E31 
X-CRM114-Status: GOOD (  16.55  )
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

A bond takes the type of its first slave.  The next patch makes
af_packet decide from the type how to validate a frame, and for a bond
also from whether every slave builds an Ethernet header, holding the
RCU read lock from there until the frame is queued.

bond_ether_setup() changes the type of a device that stays up.
bond_setup_by_slave() closes the device first, which waits for the
senders there are, but one that checked IFF_UP earlier and slept can
still pick up the old type between the dev_close() and the change.
Either way a frame validated for the old type can be sent through the
new slave.  Call netdev_flush_senders() after the change and before the
slave is attached, as team does.

A slave of the bond's type that builds no Ethernet header, an IFF_TUN
device that TUNSETLINK made ARPHRD_ETHER, changes no type.  af_packet
sees it once it is linked, and from then on it can be picked to
transmit: tlb_get_least_loaded_slave() and bond_get_slave_by_id() walk
the same list.  Link such a slave in the backup state, which
bond_slave_can_tx() refuses, flush, and then make it active if its mode
had.  Only such a slave pays for the wait.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/net/bonding/bond_main.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548f..079b8b11469b 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1893,6 +1893,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	struct slave *new_slave = NULL, *prev_slave;
 	struct sockaddr_storage ss;
 	int res = 0, i;
+	bool flush, hold;
 
 	if (slave_dev->type == ARPHRD_CAN ||
 	    slave_dev->type == ARPHRD_IEEE802154 ||
@@ -1986,6 +1987,16 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 			else
 				bond_ether_setup(bond_dev);
 
+			/* af_packet decides how to validate a frame from
+			 * the device type and keeps the RCU read lock until
+			 * the frame is queued.  bond_ether_setup() does not
+			 * close the device, and a sender can wake between
+			 * the dev_close() in bond_setup_by_slave() and the
+			 * change: leave no frame from before it for the
+			 * slave, as team_dev_type_check_change() does.
+			 */
+			netdev_flush_senders(bond_dev);
+
 			call_netdevice_notifiers(NETDEV_POST_TYPE_CHANGE,
 						 bond_dev);
 		}
@@ -2241,12 +2252,32 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 		goto err_detach;
 	}
 
+	/* A slave of the bond's type that builds no Ethernet header, an
+	 * IFF_TUN device that TUNSETLINK made ARPHRD_ETHER: the type does
+	 * not change, what af_packet takes the bond for does, once the
+	 * slave is linked.  From then on the slave can be picked as well:
+	 * tlb_get_least_loaded_slave() walks the list af_packet does.
+	 * Link it in the backup state, which bond_slave_can_tx() refuses,
+	 * until the frames from before the link are gone.  A slave that
+	 * its mode left a backup is not touched: the ARP monitor and the
+	 * 802.3ad mux change that state without RTNL.
+	 */
+	flush = dev_has_eth_header(bond_dev) && !dev_has_eth_header(slave_dev);
+	hold = flush && bond_is_active_slave(new_slave);
+	if (hold)
+		new_slave->backup = BOND_STATE_BACKUP;
+
 	res = bond_master_upper_dev_link(bond, new_slave, extack);
 	if (res) {
 		slave_dbg(bond_dev, slave_dev, "Error %d calling bond_master_upper_dev_link\n", res);
 		goto err_unregister;
 	}
 
+	if (flush)
+		netdev_flush_senders(bond_dev);
+	if (hold)
+		new_slave->backup = BOND_STATE_ACTIVE;
+
 	bond_lower_state_changed(new_slave);
 
 	res = bond_sysfs_slave_add(new_slave);
-- 
2.54.0 (Apple Git-157)


