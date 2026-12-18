Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553974;
	b=phK+spaOTDkGcjJfEjhEnOyrt3IgyIluXXxRhlL9xIvzWOD5TyGk1rk7lQaOyc5K0Vur
	 mruR8HjSzBhzM9vApao1pS8FqoE7hSnlsvdKEhtML8KV0JHWlhAHPJ9qXEQ/l5aM016/F
	 1S1JMmthmeeHh3J5xRMZJumqKxVgBPHS8vOe9wE3cbPPU8CwcUuwhvI1UE7naGLkjRV9T
	 TxxCGF6gWfIKhBDwRSFZ9lEKQz0tU2KrJm1eXijdkdM6lRB6Togp2kqGMagNGBiVulPFU
	 Xin2kvnDejr73jVJblVdwXPIECfRiV/XDyZVNWRLRs3wI4uvniT/81Hgwq1N8Vopf+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=rjRd8nGc9Fp/0soalqMfTb12DC32y4dcLYEcAPGatPA=;
	b=mSyCOy5IU8pbKRSy5kMLsZ7MQWDDVsceUv9RD00n+vbP1JfI82fUrkAYeuIPMHrBWGUU
	 gZ3Paq1p7LZiVh2P+SPB6v1ztk2fjWNhMsUNv41bgodEk4Ogo7ZY6uac8ycuaIfqQ25QA
	 YW48KKTYYtoPNpVVFypx0GQYeoQPejiekm3UvsgUWEq2p6BiblhxdX7S1t13qRbDQo3ir
	 E+7Q2P8GKuG1sjL1xXdW9dB41VBgPRATHvgz34QqIb/QXMsN/423fz/jSgZeQOvu/ERur
	 vjU3xH77nTKFMfpcKQnea5xfI/rS4NzdXiNwUnDg+yqdIelvM+Cv2jXJfwHzZ9JMIJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C93oflV0;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B571606A31D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 00:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B571606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C93oflV0
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-89d6bd67045so44647b3a.0
        for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 16:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797553973; x=1798158773; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rjRd8nGc9Fp/0soalqMfTb12DC32y4dcLYEcAPGatPA=;
        b=C93oflV0K+gTDF6PpBEW0V78Lq2N5PnH32W3jcMOBH+Td7AJkWBfURU4d7vV8eLBg1
         PBm4z+sn7b8kh8uRpi+LUqAvamSXqgiG3fWnCvhx56exzgIGIeeVfmnuF19N4cYalfAQ
         K12wfbwc7BBkF2Y9CwlGwDaqZYPN3auA2WjDyqZfjlQX+PX1tTpzG/zUSUHHD/WhnZ5s
         VLX0BcMiPOx7/kcyrc+ADvK9k+IPEwbW8OnmhTf+wz+e8unyuw6rZ6ojlPVBZFu+3pr/
         AYcAu6S1FtHrzaDd6aYdTog6pkUHazYdfY5eUAPAEqVy6dYla8NNSJsUSD9BILxh8lbh
         lmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553973; x=1798158773;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rjRd8nGc9Fp/0soalqMfTb12DC32y4dcLYEcAPGatPA=;
        b=nDDU2d6zZpBBS+0frg9CCe9dNzzf1NWyykp7riWfhIM4yFEldNo13DVDMhTfy4Xb1P
         EDd0dl1OKDhAxx2kHqJ70F/IGIFeOjKagL111u3/MRwOPdkFJMu9lNolPPmj0Cj3VFoT
         clTlRXUDSwoOjdLlm8Itr59BADH4jtvmf9kDWBM0PC6LOURQTn5iJkl8vYvg//9MCuIY
         y9nAEi7XKlgbQ3cBaqdJ+jBC1lMoxhUNgMMVzD5BPwOwtCcjjBGruwdobxu7FhGwkP9n
         +4qn6mKZJbUwf+yoflzLnrYjt9kmnLSLgtxNo8bJwJe7ktDTqH2jGzszi9o36PW+h2Y6
         hmOw==
X-Gm-Message-State: AB4q+uEqO5tBSz89BCDaJQbsWYyVMWjXfiUTBRGIAGXF0NbahZWMhgGt
	2mew280tt3N/3iFV6N34Pf08QNilwB2FRFxcTQnUMcmKKm/utNlUZtqJgEqupj7J7S8=
X-Gm-Gg: AZFdTZfdMYw61xtwzT9BTFtkALLIX13o51GrO7cEWHnJmy8lELHrP3zLddq+D6/WVAY
	cWuPjOZgrqxwmzRPkcbCTVzp5A8WU1NedyotkZ5gqst4GmgH8KaFrWP2dR8XE+fegudS7tXcWAx
	Y0NLerX0QYeu9y3CDk5SfCEgRabCMUymIERMmifyDtJIQ78bptkUlOvqfA0NGJEenRJEabkehcX
	Vt4X6bR5kwyeHS0574YK6ZRhYc3N0Yf9VPHFByI6g1oxKzN2i4+L8DlOk7fva4x8DW4o5PCXV0p
	xfhzkKG2cLm8syHQprZl+xwdkegmWs/0WYUJgeoYsX2UTV2Rimee6UZTeeVk/7h+tXPedxJHBqi
	XF1Mfx0+g6dIKBSKOTdQbrHIG60F62q2mHCpnoZY+0554Ahy3rBX8pbVCz2Jn12gtcO5WAWnX4p
	av+GY1bTtM+qvmYj02wXzA2uBAY1soo3nLqhEnMC7nN2jBZNnoEiVVVCqupFWBTHGM8XK4dc5Xp
	2SyoFsDgEdd8Ywm4iKKBgkKD0XIX9+V2J2ymIkGKCW2CPINUklzJnpuf/1ylLO98fq8y6dKXnsq
	KRnu49np0AKMTcd5wfvV48VjCQWuq3vyC3g0iyNsv/ZPzQ8=
X-Received: by 2002:a05:6a00:1304:b0:8e1:21a1:759d with SMTP id d2e1a72fcca58-8f2120c5820mr2007330b3a.25.1797553972738;
        Thu, 17 Dec 2026 16:32:52 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef79be2ff0sm9494262b3a.30.2026.12.17.16.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:32:52 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Thu, 17 Dec 2026 16:32:48 -0800
Subject: [PATCH v2] dmaengine: ti: k3-udma-v2: wait for channel teardown on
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
Message-Id: <20261217-k3-udma-v2-suspend-teardown-v2-1-de0eaa9af221@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAC9/JGsC/42Qy07DMBBFfyXymkF+xG4aIdT/QF2M7Qk1kAe2E
 6iq/DtO2g9gMYsjje65MzeWKAZKrK1uLNISUhiHAvKpYu6CwztB8IWZ5NIIKQ7wqWD2PcIiIc1
 posFDJox+/BnAeK+QnDeSDqwkTJG68Lunv53vnGb7QS5vkY+NSN9z0eb7GuspJdy1bfXysErYj
 POUciTsYRGqTA0cuDDONI5EZ/GUw7Mb+9ct1mIiKNCH3FZCH3lDGpWoVe0bqrnoDlwjNxq9VrV
 r0FgpkW0VLyHlMV73fyxib/Sv0xcBAjhK7zuj9FGpk8XrV7CRtlLsvK7rHw9wswdsAQAA
X-Change-ID: 20261217-k3-udma-v2-suspend-teardown-6dd3aecd62e7
To: Sai Sree Kartheek Adivi <s-adivi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5295; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=LflEJzItOcipw3V/9aRfhhKzASxkWCsErIYkv24lchg=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJH8zGN4fEISQa1PdguSuhuY68Vnej+nWy4H8j
 yd6e4Cit+2JAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayR/MwAKCRBZNxia0/vG
 ZcD2D/oD0yzKg0Dchtbr39KLmLxpOitW1gXmrwvILknyMCHNzuLlNQ6DJmTgcPvu1FbsUkoXTwu
 hGgZEGpPenlDtBAc8IcOQTfA2oLdJfwOAHZRbzH4CZtrV+uk1Dgscz9C48E/7ldCu4FknjHu7d0
 g/gy6CwCrbFVa+L8rW4IU17e5JxuBty6UapP4POifhc+EuqQykqa5JiUQIcAXPUsTfTrsFxelc6
 jjm7T3HHKkBUjrvsJX10EbTkhLQOLOwNT43cQeJeeDq59tcxlC1LE2rnHw0CbEmFsGqrsEtDxBm
 JB1mIWImLD6g+YsM0O/xQ9yV495OLCazjbHFh3xSznOJ4+jXk88sDplkEfLvLaYmebHdfHKTAuq
 d+qwLRiTmoB+L+GdP6arJgt32wJSJN/v3YN/dfbTSaW/q9Y9xHKIMn4M+kFpHUz1Ro8gZ9iumNV
 pNqBDsPaAZp3Saky+iTMwCysyzUTDaksbXoUexm/TZrEgpu7OkIcaMoYz6d7SqLwabqXLEgd+Bj
 jBsDbxqm1aZ8NQ/ZrMSXYp7HuDeVwSFdykeohZBYCJaWdZ9Epr9gdCkfLsVvmqYmU4aTUqVt3ML
 6h8q1STud0174Gx+WDGF/S69wytgepMeMp0lZOA7DBNcQp0a9Hvu1gVp/YigWchwsOy7Gd1VPzm
 BLRGCsXSR6xT3gQ==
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

Terminate and synchronize in-use channels before freeing them. If the
client already terminated a channel without synchronizing, only wait
for that teardown instead of stopping the channel again.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
This applies on top of v14 of the BCDMA v2 / PKTDMA v2 series [1].

I found this on AM62L during s2idle suspend/resume with OSPI reads in
flight: on resume, the BCDMA channel used by cadence-qspi for memcpy
DMA comes back with its ring interrupt status latched, and the
interrupt storm hangs the system.

Note that I tested this fix on hardware (AM62L EVM) using the k3-udma-v2
driver as it is in TI's ti-linux-6.18.y branch, not with v14 itself.
The suspend path is the same in v14, so I've rebased the fix onto it,
but I've only build-tested it there.

The hardware testing was done together with my spi-mem fix [2].
Without it, OSPI reads could still race with suspend, and the board
still hung in my testing.

[1] https://lore.kernel.org/r/20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com
[2] https://lore.kernel.org/r/20261217-spi-mem-suspended-v1-1-5b765d3b8517@baylibre.com

On v14 the symptom may look different: udma_v2_ring_irq_handler() now
returns IRQ_NONE when there is nothing to pop, so the IRQ core would
likely disable the line as spurious instead of the system hanging.
Either way, the channel's interrupt is unusable after resume.

Sai, feel free to fold this into the next version of your series.

I used an AI coding assistant (Claude Code) to help find this bug and
to write this patch and its description.
---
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
 drivers/dma/ti/k3-udma-v2.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/dma/ti/k3-udma-v2.c b/drivers/dma/ti/k3-udma-v2.c
index ec604e9db8f4..2ae45647c946 100644
--- a/drivers/dma/ti/k3-udma-v2.c
+++ b/drivers/dma/ti/k3-udma-v2.c
@@ -1533,6 +1533,16 @@ static int __maybe_unused udma_v2_pm_suspend(struct device *dev)
 			       sizeof(struct udma_chan_config));
 			dev_dbg(dev, "Suspending channel %s\n",
 				dma_chan_name(chan));
+			/*
+			 * Wait for the teardown to complete before freeing the
+			 * channel, so its completion cannot reach the ring after
+			 * the ring and its interrupt are released. A teardown is
+			 * already in progress if the client terminated the
+			 * channel without synchronizing.
+			 */
+			if (uc->state != UDMA_CHAN_IS_TERMINATING)
+				udma_terminate_all(chan);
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

