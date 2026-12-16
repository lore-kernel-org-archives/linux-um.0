Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4022A606A329
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5AUSwZ5H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp0qBxqs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZRZJmadYtVt7ibXGYH9I9ylrrACdnRlnh25c28bcukY=; b=5AUSwZ5HXxvOqO
	356Xg60W5sGW4eFI378xnik3Q2BofdpWK82/XUKS0A6WfVUkdV9Rx9pt/1e4pueo+H8JoL0u/JmR+
	nVxYdgQrwdPfCCzyIUiBt4eyfbj0fAQnRxxKKtKpwFNM0EK8sktVM1CGBoAOHKFj/JiXwC2It0seY
	/npJj6+d7/v3t/6X84v1AwWn7HzHmYUAURP4dRfb345CdrViMpFUZ4Oznvw3gwulke9ah0s0pFwiB
	HTA55LKHlMUlV+8NVF3hWoEhekJI7y33uqhqfmvxbD2Crb1F1LpLlvI5/jN9BTgbk+qeHk61R7dbx
	t1uYAAXXR9XNX8TpZLHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqe-0000000C32N-02HI;
	Wed, 16 Dec 2026 01:30:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqc-0000000C30W-0JJb
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5B98A61DF0;
	Wed, 16 Dec 2026 01:30:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35241F01566;
	Wed, 16 Dec 2026 01:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384625;
	bh=ZRZJmadYtVt7ibXGYH9I9ylrrACdnRlnh25c28bcukY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kp0qBxqs2/TE8F4EnAuP84nn+3O1V5wbJY659BIhu7llEq33XANcstf+UBBMXi0yL
	 2hC778eBvyZtCuwzu/k03r79E0qDAIM12GCv+1H7VcwYblMMtI6jgoCViv86OdMR6i
	 2jBmhhS3EJB1P7Q8OTabWv7nlxu5B+bWme1w87oYTtDx9aS+LIBlFUKb04xVaKUEwn
	 zTUjbS9ufIYE0R0d85PVgXw+l4EE/OHMMj9mfigZiCdaMsTFDcbqwAwTICCOG3noBc
	 TBcjU5kW+bN2gJZyfwfOFd4/KfVERUal4eeme2goKVZvDvGUPSvzWX/feG3CSXtHn6
	 nfB+XJieGyyZQ==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	graf@amazon.com,
	aliceryhl@google.com
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	aws-nitro-enclaves-devel@amazon.com,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 8/8] misc: nsm: reset the virtio device on removal
Date: Wed, 16 Dec 2026 02:29:49 +0100
Message-ID: <20261216012953.2904373-9-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216012953.2904373-1-dakr@kernel.org>
References: <20261216012953.2904373-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nsm_device_remove() deletes the virtqueue without resetting the device.
This triggers the warning in virtio_dev_remove() and leaves the queue
enabled. On virtio-pci, a subsequent bind fails with -ENOENT as
setup_vq() finds the queue already active.

Reset the device once both users of the virtqueue have been
unregistered, just as on probe failure.

Reproduced and tested in QEMU using sysfs unbind and rebind.

Fixes: b9873755a6c8 ("misc: Add Nitro Secure Module driver")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/misc/nsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/nsm.c b/drivers/misc/nsm.c
index 6764940247a5..c4e7913bb98b 100644
--- a/drivers/misc/nsm.c
+++ b/drivers/misc/nsm.c
@@ -481,6 +481,7 @@ static void nsm_device_remove(struct virtio_device *vdev)
 	misc_deregister(&nsm->misc);
 	hwrng_unregister(&nsm->hwrng);
 
+	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vdev);
 }
 
-- 
2.56.1


