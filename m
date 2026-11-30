Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079337;
	b=LRKwlSPTnG2bO3MZ7vq58mxLHQjnBbf6at/k4tFNdI4PPCA9ZTc0bsEgs2vcnQQ/yuSW
	 k4e6Wvv5szGEAu0EnfAYBSt2aEB+L64EXAQKSlua9uSdI8ZVTwtfwlARG0riYo4S2zHwP
	 eSkwDanr2CwY0pmRBtR9NIe+8KCEsDHSS8RZD9VWcPPHB4a0IBbUJPP8haP0mSgTHhob4
	 6ngBW0IAjf4J8esyzN5myn9N7ZVloiDx4CENTF+vfhjXAqjfpNovILRPbd38qT5wBB7Gj
	 JlVwu7z5FCnqkenyW6cscECY8uLexVrPNy+kZwPZW7t8TMb9ntZbOb+yXAot9e/WYVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079337;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JQjn5tIvK2eHA9kAFOMzJ63a25lAKOJpQCp7lv0vSgw=;
	b=Vj0MTQ8nJ4g99QTI34SXSTT9l/XhytNXNpOUtsMXrE2bHBG3Q1TVAfQeTHpjBrNvA7lV
	 jH/uCm6r9JGe9QQn1qjRPG8LJKPucQmI/PT7KEYerXyQzm8WDNqiI4bclgLI6W/ydst6/
	 Ytx52AJR8k7MyuyhWZmSoaiYPkIZhR++7zGg3lLCco2x0eET/keo4cjCp/zheNli+rDM6
	 FE7NStPFhoNBMo15F7iRHKzWhq1Tck/9m/LK1EmM6yCvnsgB+GIgb2BC+GrnoeNWi+gEh
	 gSxLWFKCnvX6c25dgp63X+LVW14K6kxXic4Pf/XfQlXKuHRcPuaCkSmD47GQoZGPLew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaxY4UP3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B071606A31A;
	Mon, 30 Nov 2026 22:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaxY4UP3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079337;
	b=V51tpDyuS7NRYJ01vsprWnn2ixKtlsT8urMhS0t66Ynw1V2QwR2m1jLZXOwWW5+VaImm
	 BEhGePr9gpoiWVFMRhNdbHsym++uMrVn88BIGcqEo82LTTUxlgLZ++DOu7dEjJr7yxRb/
	 bqvcwah7myl/nj5Ig+h8AHYbSKQayxH8hQ6Ft4Aayv4t0qmuhY99rRAntj2N00ALdLDu7
	 LvF5NzoxfuXOgQ5vvMClt/Nx34bwS8XPq4k7a5bOmjUYHhbJTW09FEyHdFuZt9+UU4RMP
	 U5rASkLfdS/cIAnFrIpDhNjPXUfU22V8CbWd9aF6A209831QoXi9C58Mj1gIHF4bvbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079337;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JQjn5tIvK2eHA9kAFOMzJ63a25lAKOJpQCp7lv0vSgw=;
	b=iPDd/k0ycdrJCIBK+/uU/o6yGQkkjiVnuNSsnELCKa2vcUojqyJblt8gkPdsxp7nB4OT
	 PsBZLWNvw4KQsD4icCyKox0daz61V/0q5r6k4WH5sua5SZp3ALBiv69mcTaLsEM3f02Wt
	 aafrbcPJA5k7oPsvKl6BxrhNluB7FEFzSW0NWN2tagWop3MCp1WbQXt2CVNabEN2polWU
	 DGTvX5rAAVzGl5vf1SZrafWpL8aApsdLR2Sn88KtkT7yvuziv1uSqkTMrhp2kBw6PfTen
	 OA2V2rhRSPkzOtIRoI7jA9co/XSSRqhVaCFC5xJ2ZTwl4QxDF3VGQnSh5UOluDfQt6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41B161F0089C;
	Mon, 30 Nov 2026 22:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079337;
	bh=JQjn5tIvK2eHA9kAFOMzJ63a25lAKOJpQCp7lv0vSgw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZaxY4UP3ZyT8HYx+FrF/8p7Fo/ZGEHvvpX6Uw8cMnWWHFpizRB6zrDW44968NK/N+
	 wK0SYD3WQCqP9uzTOKneBeQohcLhJzM2grso5y5yNowJL/PNfRQN1RDMcCTJNwy72S
	 T7zSowd9Tx9kb3yLoqXHi58iC29QMae7J9yNI0lVFRcZMs4CXkASvRxIoJSXA61GGw
	 J7XHm+tmr5HX3KrtXBBcAk1j7vxmA4NIkvqeY0CsiDQ9wvvmllVVAQVRU/TQi8CA4I
	 T8DaiStQww5H94OVvqk5i70uer7c7/bAhwFXPvlDCARwCNxY1iCfKdKha/FjlN0jSM
	 t9CfDt5CwerVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8ED6D4EAAD;
	Mon, 30 Nov 2026 22:55:32 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:55:28 +0400
Subject: [PATCH] dmaengine: mediatek: mtk-uart-apdma: Fix runtime PM usage
 count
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
Message-Id: <20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXREsJVxGJag7FAOoikcXfF8
 kv+9wIIeSaBJgng6WThdYnQaQJuwmUkxX00mMyUWptaidmUy3KFWFFhrS4Ra4j15mng63tqu99
 y2Jnc/s7hvh9ChVSGawAAAA==
X-Change-ID: 20261129-s2p-c03-aa7e4bb16aa9
To: Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 zhangqilong <zhangqilong3@huawei.com>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079331; l=2187;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=V1v0Wvg2hl412+YsoLvVLjmWRkCOa6Eb98LPX1NvGfk=;
 b=JcE0LXxVZlDQGgAWq1/pVynHmrKhAdtx14MwFkW4fknoWr1jVSWLyXLm2N8ShM8vF+aC3kUB7
 dBbvu0ZBVV8C5OYOyrYXPcjTBn0TAc6AW8G9yPB3XXc3ksYme3mxchu
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Commit 545b2baac89b ("dmaengine: mediatek:Fix PM usage reference leak
of mtk_uart_apdma_alloc_chan_resources") switched
mtk_uart_apdma_alloc_chan_resources() to pm_runtime_resume_and_get()
and added an err_pm label. It left two problems behind.

The pm_runtime_put_noidle() on the resume error path was kept, but
pm_runtime_resume_and_get() already drops the usage count when it
fails, so the count is dropped twice.

The success path falls through into err_pm, so the function drops the
reference it has just taken. mtk_uart_apdma_free_chan_resources() then
calls pm_runtime_put_sync() on a count that is already zero.

Return the error directly when the resume fails, and return 0 before
err_pm on success.

Fixes: 545b2baac89b ("dmaengine: mediatek:Fix PM usage reference leak of mtk_uart_apdma_alloc_chan_resources")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/dma/mediatek/mtk-uart-apdma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..d59a07ab1aae 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -274,10 +274,8 @@ static int mtk_uart_apdma_alloc_chan_resources(struct dma_chan *chan)
 	int ret;
 
 	ret = pm_runtime_resume_and_get(mtkd->ddev.dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(chan->device->dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	mtk_uart_apdma_write(c, VFF_ADDR, 0);
 	mtk_uart_apdma_write(c, VFF_THRE, 0);
@@ -300,6 +298,8 @@ static int mtk_uart_apdma_alloc_chan_resources(struct dma_chan *chan)
 	if (mtkd->support_ext_addr)
 		mtk_uart_apdma_write(c, VFF_ADDR2, VFF_ADDR2_CLR_B);
 
+	return 0;
+
 err_pm:
 	pm_runtime_put_noidle(mtkd->ddev.dev);
 	return ret;

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c03-aa7e4bb16aa9

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


