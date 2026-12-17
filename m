Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534169;
	b=OXDpxLJW0JecB7PK/cs3nFDLKli+g3JT+5vYr+3XPvXqh6FZ0VoPhCKOTyye/o8D+ypw
	 bRw9JpkkIlmS/ouJbmI4M8+M1AEPv4A+1ndTNrRV/sv+82fSVxuRQgo2cZrZggyxUtfvV
	 u/JK2eEQHR+pcBGSn3aCnF8GfGmxv8xTR37n96mXZDVs43tlX5AQyM83OzJD+Jpl9JnCq
	 nEXs6crVYXKRGuQTHbFj2rj6MUcKNnnZxV90mVYFBaUzRXQ8AhStgFNzWUkSColMUE8xM
	 tm2zHa3Rq4dEtw6s964qKNgn5sv8UArQKnMHZZt9jNbg5RQM80GblrY1MkNP3HYkpTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=uoNPAmwv7KLifx0tS2S8iSPEbv/3AGk+jOYtlWgBxdw=;
	b=uIob7hnlrrEJAsYiufgFWsuSxXzG9NejdQi8vydNZy5ztSM187R1BZNdytvvGllTbJR1
	 eiI5Su7ULQ3OP+4CQJC+GrWVozL8gHTd94Tva79Xj+/lAowuYu7qQvSiqbfB6G+Qxi2/C
	 ICht4+exdE08mLFhGUhUi/ZdPUX43xMhDJ5a4ecogTq6Umv8xFh36CZ87y0hDPZkVYmrH
	 3sQB8VKjX0IuALbPr4lbnSVfIZgd6OAc9G7ZfeZbdFSXapQ3PhbtW5KjZjvYtHAyDLtJt
	 JCcq+LU4AvdyAy10Vr8Zw9oy999DOZ5Cxe3kUFhq8EFF6Dwmq/V5qMAQ7YWJoolbl/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UKgKZ52F;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB026606A329
	for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 19:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB026606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UKgKZ52F
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso581549a91.2
        for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 11:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797534168; x=1798138968; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uoNPAmwv7KLifx0tS2S8iSPEbv/3AGk+jOYtlWgBxdw=;
        b=UKgKZ52F9GXYu0Z1FzMotmA1kEeaV3PWT3w/XYbYJ0LynPcJh8Y2sjrxr1Q9MQzaGq
         k3BixNTgcTT735kaEjIvxX7CTLonGWI/x6Z+g1WYcH9ZYhwbFCDK8VXBGWQvkb0Fh+c0
         ngGB8HY/5LJ4mWLr+vQuIFUFSveewu3ZE0/uG9/5+sDZdpeXfuWzW8O+UdD3D50tRPbE
         DB6XOp877tGnRUGUcwbcMLVQ+geDXmbLZySHSAGtljo+l7itdzmtP/cA2sGR7lqsIpJ5
         I9MWYCjtwFK8LSFu2ESklNSJd9IZETuw7RRqcMM5My717iPYaaPD16Av36gfT79WCWoU
         n0Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534168; x=1798138968;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uoNPAmwv7KLifx0tS2S8iSPEbv/3AGk+jOYtlWgBxdw=;
        b=VG2Gs+3euJ+fvZahFasrRIZo3uDZYHFnD/jfUVuaU+peoSbfA83HhccNFZI1lByCDW
         /QkYlS/Ox0Ywv+W38IBSV1M6rmBcB7j9tHCOB+xlrJRiWIDnrTx704dTP0MEtHLOrmAP
         asdEy+4xR5VpTBVCNQfVfEdUx9lXYQBoHtAlyJizPHb7M4pUHkgX5gPWKfskXlYQxrQO
         w5XDmdpzEFY6NNYskn4egbFrqgJ21f6q3wXUTIHPW3CJITJLn7uE/PR3UV4t+ZdQaXTa
         EqjMTUTlE12GoIcEWsy6BAmL71E8LN98vUpjLVl2BAQjc6c7ffZVxKwzi+BWiXe1nTRv
         +7tg==
X-Gm-Message-State: AB4q+uF7RuHoI3Gv8/bTfK6kVCggE5cY82Qg5t0rniJpoXMqxxkCVsA5
	jOrGdsZWNg2u5qVpHRsOafbosV/egH0zQt/awvENGifO2gKUtxvNFTR7g6E0diHpnO4=
X-Gm-Gg: AZFdTZdslSZVrlktTNrxhVLfU4YWj7GvU885MhNMoV+KI0lI0IiYBllhP8Ocwn15Ivz
	Pgv0hzNLaOJF92HXuYcTwZge6V7VeV6QeDXnMYcBk8Mp9m/MRlSHN0NDF3R/GWhr9W70snfnHvH
	syZ3Vs5swd0JBiV6OXp5RKdE7eM7wgQWuH4LbgvS5U7MWDgwXLT2mEUcsu2HzxXBYki/KykrC64
	tNGrOtDVCfTT1s0gikRp0leUfZxvtZZUca2np+P3DqF0ZYm/0XP9lYcw8BJx5h/xznlG9elAPJ9
	ClumYHHGtBsKr/RE15HljgL4wEZ9NiWKMSQpEC4hpEIILhk5B6v2+Cf/6DXun1WBDtUQiamFJhi
	pHym18PV7sCSosV/uoZeMxnUNr6BT8/WzcCRuG5oJMU2ZjotS8nsUwEAeBljhqvcAH/KsWoco+l
	s+ghFsH4ysra8nH+37ZWZwP0zZsHT+On4DUii67pcKHtvf3w8YYFrfhCwNsk0E/aVi/JoUbeKOC
	9XBRrsUAjDIgtriO5tvCfChdxCnVVh+zIXRsUx5E7DBuQEEKhkGlaCkMLfrW6tTAqLOFiy+CSDT
	StMBFedhBWg4yuy+6YUEcps6gHiGRKEEXO11pFZpzO9dvEv28Wb1So46jKKl7hDnPk3W
X-Received: by 2002:a17:90b:3908:b0:3b9:461b:5f6f with SMTP id 98e67ed59e1d1-3b96ffd55f5mr2379970a91.45.1797534168230;
        Thu, 17 Dec 2026 11:02:48 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b93531975csm18137506a91.15.2026.12.17.11.02.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:02:47 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Thu, 17 Dec 2026 11:02:28 -0800
Subject: [PATCH] dmaengine: ti: k3-udma-v2: wait for channel teardown on
 suspend
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-k3-udma-v2-suspend-teardown-v1-1-0a2ddf635933@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAMMxJGsC/y2Py2rDMBBFf8Vo3Sl62w0l5D9KFmNp3KpBtquHW
 wj598pJFrM4cDmHubJMKVBmh+7KEm0hh2VuIF465r5w/iQIvjGTXFohRQ8XBdVHhE1Crnml2UM
 hTH75ncF6r5Cct5J61gxroin83e0f5wfnOn6TK7vyuUj0U1u2PGYsUs54zx6692dVwl6say6JM
 MImVDsNHLiwzg6OxDTiqYRXt8Tjrh0xEzSIobRfzBsfyKASWmk/kOZi6rlBbg16o7Qb0I5SIjv
 fbv8gI6adEAEAAA==
X-Change-ID: 20261217-k3-udma-v2-suspend-teardown-6dd3aecd62e7
To: Sai Sree Kartheek Adivi <s-adivi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4276; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=SjJqaUsSR9rRiJu0gNYuZC5F6SMM2vNN0yLkT2ShJfU=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJDHWiK4rcHptyqZaAUaouJz+ly7ul0GWpi2/P
 yIX7XhWldGJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayQx1gAKCRBZNxia0/vG
 ZTRiEACPPk928IMA+ZzPq8Jjf3hNo1/DEaURhbRqbAUjYSnZFKCBz0q0c6QGeyRlCJ+3sjm5AXQ
 CVN2/BfOJHDDxBSSwGXBm1Vo4R4uCHa/z4N6kMmAaSjJOJWz5tdYIuOpxJZQWdz7v5HKNPfMS2P
 7VuaVu378hElLO56Rt6g2rG3W88O6SXJE5witos4tIBj6a59uyoU7P0fFAgFM18RuUfryjhTrGy
 pk8Wnzw6yK25aqQm1tuZHDjl5UQBc+8Ww2x0p2MVN+t6LBXUa7QRshCFMoICPfwzX029o3UjeB+
 7/jeQDlT6OPUWJzBizJKEcGzr01u15Y/h6I4Vi24WUQUHg4SBAsOQ4U+naMtU5iUEElykENXDl3
 kziX1zF4OpdIxqlcYTdDfoV7Je2HdUaBrjfetKD8MdoB2F3vFnvbrai+q3FSeR7V9JnlwN0rPDl
 nxcLiIfGs/EC5JdMFCpqeJu9zuM/dRTq8r6cMDtE02QctLmDeal/pYsqJm9btOPKe5EliJb/ton
 4/p8iEwR52nQF4z+4FLg3r6uQFY66f2q4tL2AytdPWy2Wf0py4iOB9EuMdfpbBivurLRHvKlzpn
 zTCmDNk7XmruXt110WkuNsrKjv59zQDD+CQWv/SUKXLFagfj8P2VlVPzbcf6kid6m6M/K1ZuE7x
 Y69m7aiLTujPndg==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

udma_v2_pm_suspend() frees the resources of in-use channels, and
udma_v2_pm_resume() allocates them again. The free path terminates a
running channel but doesn't wait for the teardown to complete, so the
teardown completion can arrive after the channel's ring and interrupt
have been released.

The ring's interrupt status then stays latched, and when the channel is
allocated again on resume, its level-triggered ring interrupt fires
continuously with nothing to pop, and the channel is unusable after
resume.

Terminate and synchronize in-use channels before freeing them.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
This applies on top of v14 of the BCDMA v2 / PKTDMA v2 series.

I found this on AM62L during s2idle suspend/resume with OSPI reads in
flight: on resume, the BCDMA channel used by cadence-qspi for memcpy
DMA comes back with its ring interrupt status latched, and the
interrupt storm hangs the system.

Note that I tested this fix on hardware (AM62L EVM) using the k3-udma-v2
driver as it is in TI's ti-linux-6.18.y branch, not with v14 itself.
The suspend path is the same in v14, so I've rebased the fix onto it,
but I've only build-tested it there.

The hardware testing was done together with my spi-mem fix [1].
Without it, OSPI reads could still race with suspend, and the board
still hung in my testing.

[1] https://lore.kernel.org/r/20261217-spi-mem-suspended-v1-1-5b765d3b8517@baylibre.com

On v14 the symptom may look different: udma_v2_ring_irq_handler() now
returns IRQ_NONE when there is nothing to pop, so the IRQ core would
likely disable the line as spurious instead of the system hanging.
Either way, the channel's interrupt is unusable after resume.

Sai, feel free to fold this into the next version of your series.

I used an AI coding assistant (Claude Code) to help find this bug and
to write this patch and its description.
---
 drivers/dma/ti/k3-udma-v2.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/dma/ti/k3-udma-v2.c b/drivers/dma/ti/k3-udma-v2.c
index ec604e9db8f4..14995e59e720 100644
--- a/drivers/dma/ti/k3-udma-v2.c
+++ b/drivers/dma/ti/k3-udma-v2.c
@@ -1533,6 +1533,13 @@ static int __maybe_unused udma_v2_pm_suspend(struct device *dev)
 			       sizeof(struct udma_chan_config));
 			dev_dbg(dev, "Suspending channel %s\n",
 				dma_chan_name(chan));
+			/*
+			 * Wait for the teardown to complete before freeing the
+			 * channel, so its completion cannot reach the ring after
+			 * the ring and its interrupt are released.
+			 */
+			udma_terminate_all(chan);
+			udma_synchronize(chan);
 			ud->ddev.device_free_chan_resources(chan);
 		}
 	}

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261217-k3-udma-v2-suspend-teardown-6dd3aecd62e7
prerequisite-message-id: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
prerequisite-patch-id: 6edf5327a51700c0b3fa52a095b20994aab64800
prerequisite-patch-id: 1c5f2a6cfb8bccaed8901964af83c3f161ba2d2b
prerequisite-patch-id: 873d5c21f9643acc4835e0b0e4ca1c9973a60e61
prerequisite-patch-id: fb0febbd039e2f80aa38819a5f0e064cf18df621
prerequisite-patch-id: b4d24e7f9f9dfbc022afdf2a156052442b2e0f64
prerequisite-patch-id: 897f3a1a42419eca67a2f08c4657b1c6caab975c
prerequisite-patch-id: 0190a1a4e5cd6d8feddb19b0c0622af3a4b8e26e
prerequisite-patch-id: e1b1da8a81bf3d7632820243323ba072f1c02f7d
prerequisite-patch-id: 2cbe1c14c5b872b7dbe236d1e1e41bb0b99a9c83
prerequisite-patch-id: aa4218b933bc7c12749853f06a720c5bcb4f8c53
prerequisite-patch-id: f437c9ef37311e4ad101efc01a978bb3fe8d26c3
prerequisite-patch-id: 6ad15ab7a71802a6d73aac60cdef4b66a0897cc6
prerequisite-patch-id: a13e52115af56fd16b86e1d38285d42aa730b465
prerequisite-patch-id: 35e462cbded22c6ff7d101d3e7f35e703ca8c3bb
prerequisite-patch-id: b02d9ecaa7548f0a222c8fc85cfec8d3754a13f9
prerequisite-patch-id: 5964e8ebdd968f6df11ced36c085838f3730607b
prerequisite-patch-id: 6c7943efa2de68674b73bb318b224044df8ff107
prerequisite-patch-id: d54cba147b1520b86b231aff2ecf7d949b7939b1
prerequisite-patch-id: 48afdd33282fa8de310f4d3a977e5aa2e0305822
prerequisite-patch-id: c7bd7da73b3baeec5f3fdaf7c27284f2ccc1d0c3

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>

