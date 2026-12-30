Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648159;
	b=kohRdVyfqE0o1o7Bp1LS5ikSqeoG2CFh05nTqDarFfiw1p0S5DJeKE+4mN4vCdRVQb8q
	 ELYu+DobVOQK1PmzW/H0/bxUrHEqTmjI6BTtx4r5sVeIMv9UMucWZyxVQCIj1jQCF+oln
	 HLG7a4c+30tLAIyrkIg75ZWpkpAOnTZEpfc8Q8OgqwUXC7cj44fz4K8Zg9eCPh81DCUrG
	 beo3muVFP7+ZhUzuJwSCMryFRNBMkZe4R6h3ZTawJuDmLZ01Nw+O/HRm0kYdZW6WIwy4Y
	 407ZiZKMSiHc3PnG0Run2eWdMSh8t8CguIhVcpx7ceRP42zXPn0uAxIDRMutVVnqWSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mls8KLky14nwCJNRuMYmDdl13eEagUEVZGVZKmaUwMI=;
	b=Dd7ou8nuvPRSVeXg2a43mMpiqi3Ybsyyzy7TCVnYR8orzXh2pajDIZjb9RpBAMLzrCDb
	 hioyANsrSzEYcBwJUZXr2Du0LJP52SxufvpnwZfMx9EyhiWS9s69i37gZVwKpJY2vsDWG
	 DmjVFatL/+8WsRBGI5K/80yRn230kK6i/2YVxKlG9TC+wO5b0ZG3G7MUoKwXRp4gTyTxS
	 jdnvbSTQNL2PjibncTb90pKN35eKV5yCAVsY1Rtp019Vdahd98EBUsRYNaN4lOThxFdTp
	 RfMUrryf2eZE2X0g0P/w+oFd075pNpRbKmUTVCPbqVMiT8s0ciF3ZFmP/nyRfjggG8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWhMN5Y+;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69078606A31F
	for <dmaengine@vger.kernel.org>; Wed, 30 Dec 2026 16:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69078606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWhMN5Y+
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so3333258a91.1
        for <dmaengine@vger.kernel.org>; Wed, 30 Dec 2026 08:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648159; x=1799252959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mls8KLky14nwCJNRuMYmDdl13eEagUEVZGVZKmaUwMI=;
        b=LWhMN5Y+yIiY68AkF3UCo4Lzq3IPUZmXdUs1WcT4GK5o/fDkXwlOTMurmcRj2vyh7A
         /Pa5o0XNyGm5TbJ17DYroiHQBc5f4sn8QLIQAwPAuEH6pm7Evh8YbQZuH1JU9LjaUQuI
         lVhVebcHl4XI2PVIBq3x/GX85j1yeMWKI+y4LM+F2VLqtVt7vPaJsFr1rECtM9iR2UI4
         xUrtLEnjvILwHa6it4BnVCguRAWpG9sPzwXmvWwQbGD1H2AfQFNP8XMaHP8cTWzpx2xt
         glq3dkkc5Gdi87TE9586NXnOFJNqCbc1B6rW7iAZMTNOzHflRxCx4QpVlxv6xex0LrNX
         xnPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648159; x=1799252959;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mls8KLky14nwCJNRuMYmDdl13eEagUEVZGVZKmaUwMI=;
        b=qEqjbg7tyrfeccLl/NkauU+OTH7JgqdEdneDfZmjCMmUIXIngIh1I1sT/aljpx7qUm
         keptQsslw6/b6Xy9kauUyEWGvYpG0IzUZed93kE4WL5CvkkbVsLI9Ab0Bock2bD2xcGx
         jqqBn18V+ZqC03FnDrBPZUKVzcFrpxvvMy5/9RSEOwFyftjTcEz5ouyzHJt524CQl47R
         V1C+rtRn4XRLl9GDPgYFXPs20MG0smKTOtrUITsubDzInJITxhb7viDoEKDds6vHF+vj
         MqnZ5af9aHaK/yV+v8lcdk4Y8NrDWqq/zVwa1omb37d4d0tXXGsb9XCF0ngrctYk3c7Q
         EkMg==
X-Forwarded-Encrypted: i=1; AL+hErH2i9Kux9fP6U9zxgxNsv9VzLlgr4/8yaD/Yogf4Zn42w4j055YXefgVMRe82QyCzlXgIPUsS3j1Vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEp4p5HZ9Lxw7Sv0B+jpyWEDXnzu8sDGCLPlinh7Kulrootuem
	LsyESWtluCk53MH8uX4hnxwARxi5B5RGDndPC5lB+msL82aJCQyuc1YG
X-Gm-Gg: AZFdTZfZyt0v7lSmt5HiQyQ4wiOP9L6xUzK/DPSWR7Xn38vx0FHfkVR5+fCHRZiE1X5
	m/KJdaOV0KBAUsuw8Zbaxz0BHn35kTVJP2WSIJWdpO2BD7LIO8mjVeymoXXBe+PnpkvuCA204Np
	hr4MaMZlQtiTflfa83kBiqr9ZYf5/sL4nHxjDvBMYcUspn0gByXAuzgAFMYrS1zT/K/2R1fgvP3
	X4LRHLoW7I7imott6WrzOfIHlsOu9Dm5LZneyFrvUX/mN2AkgKmYRJYcSnfrxttXti0wraO923x
	T4h/xhKq7C8SiPBxqbxLN7j4kZxBSzJYrScnVvfhvyy66poauCXDCFACtuyFqWfdkC+GH6r7YiQ
	lSZLCB9lEGOEBl6sS4n9PZYQaAa1eWuP6nQw2bVwPLtPsR9odEi2PQsJ+e37eQaem+7/4LiQvAX
	arp+Pha0JS3Y9yiTgj9BEy9fEOSbRrQUxn4jkxjNWqQnyk+hLcNzK3p1ojnQPzENv5rK4Kyl/VE
	vRvstvMB7OShDTnLSLo7CGHX5zXO/YFl68FHk4B/zkvawQql8vmcZqKbFJIHR/SmYR7a6iIE8xG
	axpw55iqQHhYDtQtkKu1jjAkM3lOHkhOuSVfeKAskRF1VhgHgDzu6Uo=
X-Received: by 2002:a17:90b:4ccb:b0:3bb:7763:d245 with SMTP id 98e67ed59e1d1-3bbbaed31b6mr20856694a91.5.1798648158613;
        Wed, 30 Dec 2026 08:29:18 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb71eab5csm4872394a91.0.2026.12.30.08.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:29:18 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: idxd: Clear wq->wq under the event log lock on unbind
Date: Thu, 31 Dec 2026 00:29:13 +0800
Message-Id: <20261230162913.628674-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

idxd_user_drv_remove() destroys the workqueue under wq_lock, yet
idxd_cdev_evl_drain_pasid() holds evl->lock instead to drain the workqueue:

  CPU0 idxd_cdev_evl_drain_pasid()  CPU1 idxd_user_drv_remove()
  mutex_lock(&evl->lock)            mutex_lock(&wq->wq_lock)
  if (wq->wq)
                                    destroy_workqueue(wq->wq)
                                    wq->wq = NULL
    drain_workqueue(wq->wq)
	 -> null pointer deref

Let idxd_user_drv_remove() clear the pointer under evl->lock before
the workqueue is destroyed. Nothing takes wq_lock while holding
evl->lock, so taking evl->lock inside wq_lock should be safe.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: c40bd7d9737b ("dmaengine: idxd: process user page faults for completion record")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/dma/idxd/cdev.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
--- a/drivers/dma/idxd/cdev.c
+++ b/drivers/dma/idxd/cdev.c
@@ -664,13 +664,22 @@ static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
 static void idxd_user_drv_remove(struct idxd_dev *idxd_dev)
 {
        struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
+       struct idxd_evl *evl = wq->idxd->evl;
+       struct workqueue_struct *fault_wq;

        mutex_lock(&wq->wq_lock);
        idxd_wq_del_cdev(wq);
        idxd_drv_disable_wq(wq);
        wq->type = IDXD_WQT_NONE;
-       destroy_workqueue(wq->wq);
+
+       /* The event log code uses wq->wq under evl->lock */
+       if (evl)
+               mutex_lock(&evl->lock);
+       fault_wq = wq->wq;
        wq->wq = NULL;
+       if (evl)
+               mutex_unlock(&evl->lock);
+       destroy_workqueue(fault_wq);
        mutex_unlock(&wq->wq_lock);
 }
--
2.46.0
