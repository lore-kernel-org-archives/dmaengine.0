Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614238;
	b=xPtlCw0BA/AkNgim8jEB0nt+jH5wmj8wrMdLsSXbQVw6Ozehs6sbvM+DSF1qDNW0hN4L
	 97+RHcCwbUKXwxWCndvbxDnCBU5Aknh5y4Z+VpFvG/YPmtquQtMtoTA4xCzVcmioPCuis
	 Zb+6+XAd3RH7ZvDw2KUqPc7vZqclQJjItC5/Qh1C4++Hs3tU9VbvdHGpxQM2BoPj9jOMx
	 c2Pw4TOjlgWg3XM8znmXHj7W2oU6yMRdO4wiohy2NFcCOkMR/soW0eBnNWKUEHu4/NclT
	 k65wlj7MRmLMjAWDzVgQG4Uk8BhNfPOrurLNx5iqC7RvM4L7m4uZXbDHbvpe9iimk4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=y6Y19vhyJ1cnru9VSwyCSoA30WRBdehI98E/6hYh5Ko=;
	b=MWD910IbSj5U+oy4coWaFuO3bNjfy5uPPxbqNEq+9xz3dIuW8ZUMmnmQRlykspEJ8VSQ
	 1PhW2gYZgA3MJCnWHKnffMmo1mGn6/bNqrUAQxI1JX9L06bhLnetbXVsprq0V62tiqBbg
	 ZOOFbsSRIhB0G0/dgawYt74hiW1rPvKf5bXDbancubndY9HNdfoRyLUzuk4cjCKGvVoLC
	 p3cWI16edbtGSOa7FW2UJn2RL7UkNn+tWgt6PxpZCM+TuTMZwZQ/bR1m1lg9PKx1CxwGE
	 vs7TxgtSDdNQmDDJWfBFCCQsxpwBq87oir+weOcC5JbVylmIQNm0vYdPye0XMT7KUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BjvcHPIA;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C61606A69A
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 17:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C61606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BjvcHPIA
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so956126b3a.2
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 09:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797614237; x=1798219037; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y6Y19vhyJ1cnru9VSwyCSoA30WRBdehI98E/6hYh5Ko=;
        b=BjvcHPIAu3d6yqo4n//Eos/NjIQR4sIA3DP8adUE4Nky15MQ28+eM39rnTzX6eGuri
         lbjVu7jGbCMzpUGvLK9+9lHjfQVVK314H7UGH4LLI5vBFLu1IXLSrT9Dbd3H7bVNceYz
         ksO4flU3HPopNoLhQtJPMpwHhDgDVTwKe7nG4QMFomU3yCV8kMqrIwyKsII8i42nPE0B
         BBeLUPbhyfjCtPjXpcfmQNR50iL5RiDe4HKOOdQl9/a+Rx37sdalGlkGMK3fdrKkhr+T
         FtV0oap8UBsV7CedoZ/XWauUkrVNz2ao9qeCdZl/2Beaxx4Muot9DdlD2VejNo+FKiPY
         tblA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614237; x=1798219037;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=y6Y19vhyJ1cnru9VSwyCSoA30WRBdehI98E/6hYh5Ko=;
        b=QZg37s1VkWkYfk426c1zdaSeC7IAFjpExaD/R5I/Ln1XC4GumgQGg/5GAW8g09lktu
         ++fAcqD9xmY52+NzJW0aE671jnAb5OR6H05OrO6wW+ESreS8hQ0UDThQgJjplD+v7qQ0
         HwatmeYokVUak7ggAu77g+6ojBIpSg/X4v/imvG2juQ1zPPH+ZGKjReyMpEXRyToPjiG
         sZIWbg5RLxktXJAazuMmi1o0yx7o6awCVLHFnbZnD6On9yFjjjcmE1FXSt8NcIXLhePV
         ScEuuFtzX2sNVZcliqewYJrzhg0sSK0Z3SL3weNDvFiIiWNNuh4QCdjfwqFZWm48RVmi
         bDCg==
X-Gm-Message-State: AB4q+uGWNm0G3cgeQfvOX+q7itCRhmS3sLrAdp0dMhE83lU9l2ZY39xk
	YKg5dobgGGSFRGFQumHv+hbYpnBOiFkOvAs1jWEHR8YKfHS8DN18nJr79z7++WqCoSM=
X-Gm-Gg: AZFdTZdbZ0r5gN7kW7/MjGND1BOqsVSiIrqEjFZmx1ZShBWvP6uSQEYhEK0PXPExBcW
	3Jda/HiQVJ+p6pGLn0XXTehJiCFitldIX+PCChEWmE+yWRYXjat/QiPMiLDBBlVzt6k2i3UHMoN
	eSPERkopMpw2Ka3ncCweRIyXQSZtciCdQNGf6rqhOUaipT19ckyHQLh60T/Fl5uKRfa6JtCn/Ry
	bwD04lZcz/gIAOoknveIJP4EDB8KN6PfFshs+mv4lGqLsa+HDKoT4Tfg8rTWkyhON1UP8o/HuZ/
	pFz+Vrl2lyJ5Abqo1B4OdyTDzjj9NRp1URU5Kj9pFhVaWY0hRRf3I0TqJU7Wt/D1A730snYQHam
	pVINKpLKT6pDMLohHgI3KublB3Yg1Pv5Fy+6W1qyemTJvIffSb5hc1UfraRDc7rrtY9arK5V2dm
	Qj/a0dRuIVZe78/RJgW75wznxSOMOdmyNIvBFWKixGduP+CuprWzu+Uwi+18wAoS/WFw2lUEgaB
	IsB0K3ywQGXsiB6Vi3gdjxNnTaMEvvUA2Y/SBMJDyMCHgiLUjApq2QFg49MqUttDEmbeExEFwAG
	tUcbSySWWwBQ1xNs+ry4DP9RkIsO7id+W0NrLRpybn7SolQ=
X-Received: by 2002:a17:90a:f945:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b98f5dbd81mr2518790a91.4.1797614236864;
        Fri, 18 Dec 2026 09:17:16 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef79703c94sm11416847b3a.15.2026.12.18.09.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:17:16 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:17:14 -0800
Subject: [PATCH v3] dmaengine: ti: k3-udma-v2: wait for channel teardown on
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
Message-Id: <20261218-k3-udma-v2-suspend-teardown-v3-1-a3d50dc98c51@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAJpqJWsC/5WQwU7DMAyGX6XKGaPEadNuQmjvgTi4icvCaDuSt
 DBNfXfSbidOcPDhk6zv/+2riBw8R7EvriLw7KMfhwz6oRD2SMMbg3eZBUo0ClUNJw2T6wlmhDj
 FMw8OElNw49cAxjlNbJ1BrkU2nAN3/nuzv7zeOE7tO9u0Ku8bgT+nHJtua6LnGGmL3RdP91SEN
 XE6xxSYepiVzlOCBKmMNY1l1bV0SP7Rjv3zqm0pMmTofdoXqtrJhivSqtSla7iUqqtlRdJU5Cp
 d2oZMi0hirXj0MY3hsv1jVlujP50+K1AgCZ3rjK52Wh9aunz4NvBaalPP+A8dZp1jyUQ76hDVL
 92yLD/wbgo2uwEAAA==
X-Change-ID: 20261217-k3-udma-v2-suspend-teardown-6dd3aecd62e7
To: Sai Sree Kartheek Adivi <s-adivi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6150; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=K3QVlR7vTmLk2tgm2H0UTfdaH2rBmbbGZ3DrVQYoaJ8=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJWqbqoMqH29Bn3/7E3r6HnCB0fugCy4mbyeCi
 Oj22e2pkeqJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVqmwAKCRBZNxia0/vG
 ZeX/D/4iKuVIqp/DRNJupPOBsnCan7Fjj42orbnVF+hbsDpxIm7i6CiFb4A7kPvRbHYJ8NyEgh2
 kRzhV33eEdipL1AcLU8+lr4L6x0XaDfRwMT9YsYiQLe0eFzIvGZPiMhioPecDXocINjfBJIg9IW
 6gilPN0w2f7nsSBP4oeHPBVtq3FC9+f2zOWnNO2giewQaFkSxtMUYSCop7nia0dVC4c2SNzdtMy
 4N38kYNl7DWtjhBrO8NpPGR0eYL0jsNFx1gJTJMlrphDSzCSymy1L96n/bhCleNPei3bR9JPg22
 g+hf+RRj7HVGLHeI6ybBlA1l5X7H2eixNOFEOZITBwL58pDcbx7QuYBghM4jnqbTd+efzlNtRaD
 12wHjCy4nE3W44t7S7F5ubuW7gZ/bBMVlXwxNa6ADhPE0o/ztHJ/lZqjeeWCScXS8nejrBSqX1m
 rJEnJel5NkhbhePUzuQOYQzBej8+Mxxtmj5yrr0bxZFAQHZ9qnVPLBQRV6tIF+H4gxezFJXjiCx
 hwzKNN9JGhIGF2iSPFw+Lo0O5M0xOC+eDe4t5Z85Lsfhsaz3XhISeYc28J3GXzJLMGEP3SIrIkn
 FT5tHwUU1+H5ZlFL0XVYWBio1VUuVB2cb4eufaRkIlwAOE1jMy/y8ywTeaDyqhhjnH0/e0rsB16
 QmAajej4Gb5dAaw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

After system suspend and resume, a channel that was in use can come back
with its ring interrupt status latched and nothing in the ring, so its
level-triggered interrupt fires continuously and the channel is unusable.
On AM62L, with OSPI reads in flight around s2idle, this happened to the
memcpy channel used by cadence-qspi, and the interrupt storm hung the
system on resume.

udma_v2_pm_suspend() frees in-use channels, and udma_v2_pm_resume()
allocates them again. The free path stops a running channel but doesn't
wait for its teardown to complete, so the teardown completion can latch
the ring interrupt after the ring and its interrupt have been released.

Terminate and synchronize in-use channels before freeing them. A
teardown can already be in progress if the client terminated the channel
without synchronizing, so make udma_terminate_all() not stop a channel
again while its teardown is in progress, while still draining the queued
descriptors. k3-udma shares udma_terminate_all() and gets the same
behavior.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
The patch is on top of v14 of the BCDMA v2 / PKTDMA v2 series [1].
Sai, feel free to fold it into the next version of your series.

I tested it on an AM62L EVM using the k3-udma-v2 driver from TI's
ti-linux-6.18.y branch, not with v14 itself; on v14 I've only
build-tested it. The testing was done together with my spi-mem fix [2],
without which OSPI reads still race with suspend and the board still
hangs. With both, the board resumed in 20 of 20 suspend cycles with
OSPI reads running.

On v14 the symptom may look different: udma_v2_ring_irq_handler() now
returns IRQ_NONE when there is nothing to pop, so the IRQ core would
likely disable the line as spurious instead of the system hanging.
Either way, the channel is unusable after resume.

I used an AI coding assistant (Claude Code) to help find this bug and
to write this patch and its description.

[1] https://lore.kernel.org/r/20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com
[2] https://lore.kernel.org/r/20261217-spi-mem-suspended-v1-1-5b765d3b8517@baylibre.com
---
Changes in v3:
- Move the check for a teardown in progress into udma_terminate_all(),
  so that queued descriptors are still drained (sashiko review of v2:
  skipping udma_terminate_all() let the IRQ handler restart the channel
  from them). This also changes udma_terminate_all() for k3-udma.
- Link to v2: https://patch.msgid.link/20261217-k3-udma-v2-suspend-teardown-v2-1-de0eaa9af221@baylibre.com

Changes in v2:
- Don't stop the channel again if a teardown is already in progress,
  only wait for it (sashiko review). The teardown-timeout case from
  that review doesn't start a second teardown: udma_synchronize() ends
  with reset_chan(uc, false), which clears CHAN_RT_CTL, so the channel
  is no longer running when udma_free_chan_resources() terminates it.
- Tested v2 on hardware the same way as v1 (on ti-linux-6.18.y, with
  the spi-mem fix): 20 of 20 suspend/resume cycles with OSPI reads
  running.
- Link to v1: https://patch.msgid.link/20261217-k3-udma-v2-suspend-teardown-v1-1-0a2ddf635933@baylibre.com
---
 drivers/dma/ti/k3-udma-common.c | 3 ++-
 drivers/dma/ti/k3-udma-v2.c     | 7 +++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
index 884f60517a09..5d7d54596da6 100644
--- a/drivers/dma/ti/k3-udma-common.c
+++ b/drivers/dma/ti/k3-udma-common.c
@@ -1619,7 +1619,8 @@ int udma_terminate_all(struct dma_chan *chan)
 
 	spin_lock_irqsave(&uc->vc.lock, flags);
 
-	if (udma_is_chan_running(uc))
+	/* Don't stop the channel again while its teardown is in progress */
+	if (udma_is_chan_running(uc) && uc->state != UDMA_CHAN_IS_TERMINATING)
 		uc->ud->stop(uc);
 
 	if (uc->desc) {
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

