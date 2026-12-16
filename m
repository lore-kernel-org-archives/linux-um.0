Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0056F606A33D
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nks/gUFh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPA/JZ/Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NjOir0ZWzks2Ph7LdmrnLTh8oyFYRydjip/2qgXoDWk=; b=Nks/gUFhlAy20igL5UXNiGDzKE
	SuWgDXW3RSa3J3Ul7Z6pGGqNJeG+x8jNr6H1ZqKF9enU17kWhISkwuTRCDjKW0CZWPr1bXwTLrMqH
	lzWjlfUvA+1jX4kYOv2TOMonT+zD90ZWHlh5fUey7dOG6UuY8EAXJ9moERyrr+0lm9yqG4hHkM3Ql
	2ENtgueaeYDgEBPSg7e8zUej4UHR6RPSsx9SAhpsPwtVGW0TC7cW9+FV+E0iTG5ajKTl3kC2EYH7e
	oaz5/TSy1TG4lghKhBZojoWlj5XRmWylIQJToTZglt8w4rYZ6uNcmKdc1YroJmxwX1IDPzfFFKyz6
	hx5r0NXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqJ-0000000C2oj-0jLx;
	Wed, 16 Dec 2026 01:30:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqI-0000000C2oS-2zDP
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FB3443F87;
	Wed, 16 Dec 2026 01:30:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE0C1F01565;
	Wed, 16 Dec 2026 01:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384604;
	bh=NjOir0ZWzks2Ph7LdmrnLTh8oyFYRydjip/2qgXoDWk=;
	h=From:To:Cc:Subject:Date;
	b=BPA/JZ/Y/Q1AN5Hu8HqE99YvDtMxI8Z2P8LVPzdXlriiW7I23efSLafACkHwqy0HU
	 8zk/mXW+wP1ILCzObBhXwzrX7+E7LF2id/ZrtIcLZFPxPHjrLFofH4ku6WqcQcbxol
	 vbtInKiuafDPDMW52DFlaKG/3OBfS0Li8UGaO7C8g3yxSqBzeSK17yTvkpKHyt0rku
	 xUp9f4nB4UPTmHnhOe7ZW1gldE+Ip2BGa1Ff7ih+JSMsmipKqzuWv9xz14A9fJoWjg
	 mDtaXS7/vc42vQnlbrOe10mP0ave5avpErwYK5rHolkHlmwd0EJep7CiiWPc4qA/HG
	 iA54aUalAamvw==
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
Subject: [PATCH 0/8] char: misc: synchronize file operations with misc_deregister()
Date: Wed, 16 Dec 2026 02:29:41 +0100
Message-ID: <20261216012953.2904373-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, users of miscdevice can still receive file operations callbacks
after misc_deregister() has returned.

Consider a driver registering a misc device in probe() and deregistering
it in remove(). Userspace can still issue ioctls on an open file
descriptor after the underlying bus device has been unbound from the
driver. At this point device resources (e.g. those managed by devres) may
already have been released.

Today, miscdevice is pretty much a thin wrapper around a character device.
Once misc_open() has installed the driver's file operations, it's up to
each individual driver to take care of this synchronization.

This patch series extends miscdevice to provide the corresponding
synchronization. For this, drivers can opt into using struct misc_ops
instead of using struct file_operations.

For drivers making use of struct misc_ops, misc_deregister() guarantees
that no further file operations callbacks will be invoked and that all
ongoing callbacks have completed by the time it returns.

This includes ->close(), which is called on final file release or
deregistration, whichever happens first. Thus, drivers can release their
device resources irrespective of when userspace closes the corresponding
files.

Drivers using struct file_operations directly retain the existing
semantics.

As an example, I've converted the Nitro Secure Module (NSM) driver to make
use of struct misc_ops.

With the current driver, it's sufficient to open /dev/nsm, unbind the
virtio device and issue NSM_IOCTL_RAW on the open file descriptor to
trigger a use-after-free in nsm_dev_ioctl() when acquiring nsm->lock.

(I reproduced this with KASAN in QEMU both with PCI hot-unplug and sysfs
unbind.)

There are a couple more drivers on hot-pluggable buses that suffer from
similar issues and can be converted subsequently.

Something to bikeshed is the naming of the following structures.

  * struct miscdevice - misc device registration descriptor
  * struct misc_device - misc class device structure
  * struct misc_file - representation of an open misc file
  * struct misc_ops - driver callbacks for misc file operations

The name of the existing struct miscdevice is somewhat misleading. The
actual class device, pointed to by misc->this_device, is reference counted
independently of the driver-owned struct miscdevice and can therefore
outlive struct miscdevice.

It is technically more of a registration descriptor that a driver keeps
alive from misc_register() to misc_deregister(). Thus, a better name would
be struct misc_reg_desc, or just struct misc_registration.

I've kept its name as-is to avoid unnecessary churn, but I'm happy to do a
treewide rename if that is preferred.

This series is also a prerequisite for extending the Rust miscdevice
abstraction to support parent (bus) devices.

The series is based on the latest revocable patches [1].

[1] https://lore.kernel.org/driver-core/20261207033612.161242-1-tzungbi@kernel.org/

Danilo Krummrich (8):
  char: misc: factor out device lookup
  char: misc: introduce a core-owned misc_device
  char: misc: factor out minor cleanup
  um: harddog: preserve errors from run_helper()
  char: misc: synchronize file operations with misc_deregister()
  char: misc: add ioctl support to struct misc_ops
  misc: nsm: synchronize ioctls with driver unbind
  misc: nsm: reset the virtio device on removal

 Documentation/driver-api/misc_devices.rst |   3 +
 arch/um/drivers/harddog_user.c            |   2 +-
 drivers/char/misc.c                       | 438 ++++++++++++++++++----
 drivers/misc/nsm.c                        |  25 +-
 include/linux/miscdevice.h                |  68 ++++
 5 files changed, 444 insertions(+), 92 deletions(-)


base-commit: 5d06c4fafb59def5ebb3bea6fb90d19a1840c9ca
prerequisite-patch-id: d84325fe6f00b895449e910202c3fc70fe081d5e
prerequisite-patch-id: 0a55357debbcbd1406e6d1e933ed0ca8e816f761
-- 
2.56.1


