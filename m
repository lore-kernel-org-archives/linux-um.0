Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85DB606A31C
	for <linux-um@archiver.kernel.org>; Sun, 29 Nov 2026 21:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yrXm9K6R;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=AclwH0XS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=htss3fku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VjHMIfI53uzAgIXaARXry7nuWx4yT+jLVI2Vy/w/QBk=; b=yrXm9K6R3HHUyKuPF14a1Qn2eM
	B9U2/hcp/tHIuQ9du3xqCMx0pN0jAZbS2Z07rVhb5rXLk8s/iegqSOf5aiwP0vtw0W6jcp7PsUuUf
	18OENxGwKS8YgEC/UepEY2DfGzmfh27IhkID1wbXLAec9mXdPUjOMUFRoffHuSuUsYAXBRwEx4KXN
	RHSmEB4eQwraM9hNodP4Ol/G1BGA5285JQL5vL4BEmICR6h2Z/LWewRHWkq3RaCmias7C1EJRpYII
	RsHBx78Uc23khGQMN4/+Bedi1VJA3G3yME5EQR4uypez9d9JoCijLh7yd4pRBve7rxTV8I1YVk+Ka
	RtX/5ejg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmWQ-00000002VhM-0QGb;
	Sun, 29 Nov 2026 21:33:22 +0000
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmWM-00000002VgA-3ljI
	for linux-um@lists.infradead.org;
	Sun, 29 Nov 2026 21:33:21 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8E3E77A035D
	for <linux-um@lists.infradead.org>; Sun, 29 Nov 2026 16:33:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sun, 29 Nov 2026 16:33:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to; s=fm3; t=1795987994; x=1796074394; bh=VjHMIfI53u
	zAgIXaARXry7nuWx4yT+jLVI2Vy/w/QBk=; b=AclwH0XSeOi4WAnzQvXwgKXB9l
	Wpdn2SFmKfYHS/Qr08g/OlkE9u0v2es0m3eRGTPxVXavjXwxbV8YBioTG0KCMEbp
	Ix66GtFK0jUoyiCuPNBJqBordjxfXCrRUTDXH8WMlnVngwRZue4g7yF49CtPjzSn
	aESXVZ1UbxlnA7pBKzLitrG0ruikBlubpVCvOQvdcF6AAgzHe6M9+Sto9OPW+dBm
	GRnvwNd6cmTF4bonkwM5VEnUY0vh4G8hUG3kLIgpa/O4JM32s+eyydzm/A8yq7Z7
	28X3VsZZ9+iyLDE8VTsEo6Bz1mOWcSD3UwF3HVMiM8GlkSP9ol6aatY3lEOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1795987994; x=1796074394; bh=VjHMIfI53uzAgIXaARXry7nuWx4y
	T+jLVI2Vy/w/QBk=; b=htss3fkuVQJkmFVw/hPnsEArr2XyyC7zaVpObeEThUL8
	thz7Ctx6ABmjNId4ocJQApa++eAH9hpQafVeUz0KIlapO2VArvPvGNXQkWfOdOHG
	XlWRXAm9isp1DCryepG4USIIYt1W1fUTxjEDCklc2ykL8hjZAJ2JIut3Ed8Z690F
	+z+1BTvV/QLezqfd2vZ+eXS9Zu7hnQP0nVEBtgTe7X66J1FcXYEs7QvzkPfoEfHH
	PpUohbsQoF+ZGMUDbSQuZ4x9dSwOBqmQlA1FtBOTsRleCgCLXUVXSCDrsweROMLq
	+/YZMoUdNA3/zkVGDJZqH9gLMFxhnBLS9KdwZL6uNQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795987994; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LXVtQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:qV++OKDdzYQYShra16FT5g1qZ1wTb6g5WEUc5hhwZdQkJaF
	ZofFzbXHYp1ZL6fpH+BTchs0zTLJUbF0gIBAcpwhz1KJjNzsQH8g4kFbWYmZlf6J
	wDdUGpaAKFCLgjq2zsElmQAGOD8yltNqJfN2huzM0+yX7N6jd7mc+urT8GVXdYhT
	IXmHr1E7P8qS7BURS+povHadJ0GcWfLZZNCmRzm3zgDwGfUlfE2vKjREKtv16zHd
	TAvOHPMrc+sDyDnPikmkMCeHgwJQ8IYtRybYJrxWhC6NbBzCfeVgVikIgVbeGMHK
	kRrgkGDqDgDpRo9ITy/HWe5JQMPCZ0etfcB0mdg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,reply-to,subject,to;
Message-Instance: m=1; h=sha256:DoHfzUWb2Q1HE/KgnFRD/zDJzgwgA9jBZEKS3SnSbiQ=:YzXDEwVR9eNPmll2e24GgmtCuMURx888ahEhcATOtbs=;
X-ME-Sender: <xms:GJoMa7R6b89f8Ys2e41FDlJUnK89VkH_Nys3T-ZXwc9krS8kY22tTA>
    <xme:GJoMaztUiMV6ZCQKKjUew6ZpExNikvqmhyeWyV8KAE_WX_QapJ623vJesBGmWzThY
    j4J7XBA4yM9XanjO5iEK_meKCu6EAEe3_ssUzulpm27Y5tm0v0>
X-ME-Received: <xmr:GJoMa14xDBl9a3O5fcjV0OTcrXU1jbE9u-ooy2F-kflV_YLUXUSjxKONjOuaKtdZKNk4bBJfXAWn6ABk1WauhjTGPH-ByXE>
X-ME-Proxy-Cause: dmFkZTGMYYIeWdLBRtLnn54B80UgU8+UwZTIrgiHFhNPuZ5Yk4MhiCV6Hkr5aD8WPoejJC
    bGP4lhKXhheTjaYJ/3LtPAOxcK2vd6eN/tcmIT6CNKCk7syym205YYIcAjVm67lrV4zFq9
    bod4Z4l6p4wBRwIsmFTdEdS8fYX5Tu7EHOyIqspqVSnGQJOVoVgMaXV9EjYopmn6+h2BiY
    qPUVfgrV6/MT0abRVU6rP+7ZJ75YePsppBrEmV+TfRhoeswMGGJwYDqB4AsmCCTsSjXwvS
    hVxkdCm7q2i7718hPF/gDcpCW5QSO2PHtV6XbgZptT5ZHB9+WxDey4Z9u9SbPvoR6N32DD
    8AWu2DWg20VS+5J4yJYKdRy5Zu5AxnHvLT1Hs1KQAiAf8WwDq88CnKMmBgrAqCSJI+i68S
    e02X/gedavKN5bcvKbAon4Yzk2GNiB8zhl/APZGZDt3rrUIDirxWR0obPxZJAuatALgsDu
    eMAcmDEoU4D6Ct4fLT9H16O/3Q72bSU0VPRxJSIW1MHgqq4yG/kcU4kfjswcBzXI2rGZrq
    oPHGujgpX1vQnEzhsiplJbxbZ2GZtcSw39pKuBo5yN2nalc2wF0t6KBS5K88b+Ai6SEMJK
    l1ctlrOjcnp1jgvI+P+eH0/8Zk2kcx/kO+wCxQbvgiAcglgHeh+vsd64yHjA
X-ME-Proxy: <xmx:GJoMayKx6cmVEZ88lG6kGSMa1fPjXQLHliB3tj65Bt5b5cHWQWwLgw>
    <xmx:GJoMa_TrW88cKCqukLLqld-x2q3Q9CLITtB5WEJ0WcBTEtRs1Xu0zw>
    <xmx:GJoMa1qG4nmzZ24ZQMjyHNxkggMORUMqz9GqZhkBdlIwLnQy7ViS5A>
    <xmx:GJoMa9ZYbITesBSDJYq-G6lSSZzdA08JrzHkr2GEua7ZIiavaPgPGQ>
    <xmx:GpoMa7wFWRmm9gIyTz4EOse9dHIF64iloTnFlt6GvYVoIxCsj1UNgxjl>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:33:08 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	coda@cs.cmu.edu,
	Jan Kara <jack@suse.cz>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jeff Layton <jlayton@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-kernel@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-fsdevel@vger.kernel.org,
	linux-um@lists.infradead.org,
	linux-afs@lists.infradead.org
Subject: [PATCH v4 0/8] multiple-filesystems: prepare for changes to VFS locking
Date: Mon, 30 Nov 2026 08:21:36 +1100
Message-ID: <20261129213259.2837044-1-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_133318_981480_19090C1E 
X-CRM114-Status: UNSURE (   9.71  )
X-CRM114-Notice: Please train this message.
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
Reply-To: NeilBrown <neil@brown.name>
Sender: "linux-um" <linux-um-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So v3 was a bit of a disaster - sorry about that.  I hope no-one spent
much time looking at it :-(
But I'm feeling better about this one - which doesn't try to do as much.

I've fixed up a whole bunch of problems that sashiko.dev found in the
afs patches, and made the procfs change a lot simpler.  Hopefully it
isn't too simple - it does mean iterate_shared can sometimes do more
work, but I suspect the cost will be small.

I now understand the context of d_add_ci() and realise that it has
significant implications on my design.  Any filesystem that uses
d_add_ci() cannot cache negative dentries because (it seems) there is no
canonical name for an equivalence classes of case-insensitive names.
And that means I cannot lock a "name" in a directory by locking the
corresponding dentry, at least not when the name doesn't exist yet.

I think I have a solution for d_add_ci(), but there is some non-trival
prep work needed so I'll delay that for now.

So here are tiny changes to coda and hostfs, several changes to afs, and the afore-mentioned change to readdir in procfs.
The goal is to
a: not drop dentries while an operation is on-going
b: not call d_alloc_parallel() while holding i_rwsem on the parent.

I'll follow up if sasiko.dev is happy, so feel free to ignore these until
that follow-up.

Thanks,
NeilBrown


 [PATCH v4 1/8] coda: don't d_drop() early.
 [PATCH v4 2/8] hostfs: don't d_drop() before d_splice_alias() in
 [PATCH v4 3/8] afs: don't unhash/rehash dentries during unlink/rename
 [PATCH v4 4/8] afs: use d_splice_alias() in afs_vnode_new_inode()
 [PATCH v4 5/8] afs: use d_alloc_trylock in afs_sillyrename()
 [PATCH v4 6/8] afs: use d_duplicate()
 [PATCH v4 7/8] procfs: drop parent lock for d_alloc_parallel() in
 [PATCH v4 8/8] afs: lookup_atsys to drop and reclaim lock.

