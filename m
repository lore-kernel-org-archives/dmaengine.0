Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654791;
	b=2Wq/BMnX1yJVY+wsw+PtvwvjuH57JMTdUKDhDzrmjb5v4Lhes5hrQmQRDSp3oQ8pkqZE
	 cyOtirdz+N1me8PgllmtV40GZ6539QXEAj+Crny0rxyds4LbtxiTjN9tuDKe7wujBiq/V
	 5nXIn9gsPKRGzgFDLqC9mp3amA0IcOkeXsuViN/aDJeHqP6qOu3QYaKS/dMJolxlZMaGJ
	 gHahvhp9U5jrjU5hsTx9qzVyE04htXRUq/aME6Yi/gAxQD4jQMWRTxyNa7slLrPvkTEHh
	 cEuTkigFBjYltbvDHdOxqZewk3GXyvzsPQb6ztK1Sp11cNPoFBzDvSf8DQFq3GvBGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oFTiTt3khHe4gcG/V7bH5yTLNv0gQMUUVpIM40nJp34=;
	b=jyHCyCCcdFohqOHl6wl+fUgQtTZW0M1UrzB+1Jn7TEAGFjXtSwDAlDOxZ3/x72lCNGr1
	 eMmv+UBL1TdMxnqxLWTiY4Pty8CgcLsD+yFdtt0/ezy+U4+5Hi+ybIF294KKpN1Ib/tfK
	 LxJeS2OBrCpOYDq6e9I++vWwHkOn6Txosc7fXrwG4R5wc7NubZYrDvTGYkZuYUvbKF9wY
	 i7MALnwS8LYTJpg14VtlZHETjRTjbyURIDSg8Wet4igT7I6vDZeDExJARZmc2x9WTW7xU
	 BrlisoKeoPFMDwF0t7nn5u+Zh2SKz8dtO8obORtAlSJ/am8LuEwOBWQQ62mWVy4kj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHMnjJIG;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F77B606A333
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 04:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F77B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHMnjJIG
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-48ed0b68895so1814052fac.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 20:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654788; x=1798259588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oFTiTt3khHe4gcG/V7bH5yTLNv0gQMUUVpIM40nJp34=;
        b=HHMnjJIG1gDQrsjYPS3T1bcnsQM4s46Rj/2ol67UmkREfWFfgCcBE5GcWffWaUsONK
         HLkdtYjHisgmPHj2F+qJ0s6Ujg1qoPdK1yBUUFFmtuLHvn80VqV1qWL4bKHZzC6LfSbn
         1YEP4GFubGv6vmuqz6pzIlkGODyym9PIMmSwjmezYrFt+xyNstboRObwIXJigmC4KLsy
         GaCwJNmGdiPODn8c6kpEs1AHb50J6peIRcLTqJQcorTGFOEX1ksb8NvKY3Kfavsyihpg
         xZZeQgg6scCuDPGm3rY5aSo5VzI/gw85byrlkoq79S+TTgPLPh0l59hmxnJ9wBh1GO7k
         Wj1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654788; x=1798259588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFTiTt3khHe4gcG/V7bH5yTLNv0gQMUUVpIM40nJp34=;
        b=N0g4o9EZhnAo1lqGMlzr2T+PXGZMWq6yTtN8Jp1pWXJSTb22ItEzSe1+BQ0Jh9dZR/
         gan2/i/syCtFvX2RkjwT93x7n/kqgacjGaUW4T4g9j+hk6ILA/Iq0G2dknsqfo+ROqUc
         p+CHuRSN9OQjNqi+2SEf6p0AA95z7BA8N0RauuMnE+lzYGjzEzXnnMOl8eMdjogeLXX1
         Ie9OV7FL+GWRMQdZgAaBEBm1azHAKQcI35vGCbCO5ZynsLbsecWWSRhUupWREOA+7F3z
         bPpI7N7kZfE+4u8afE/6TIgDhzMkrShpePZ4Azwz1Zx5o5LiK6IyW1vWGacJZ2P7c06v
         R8Qw==
X-Forwarded-Encrypted: i=1; AL+hErHmV/GqXmdzkbmI0ouuLXZImao3zAda+kzNjMrGb58sbYXx+w9dmWHup824DPHOiJYifoMvz1e0xhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuJbfqHZkcTZivw55kBYTqqYOCC1l3pSKa1OvL7T82oeCLcMRr
	eb6JhZoRoPtNnHtUfY04wMqbEL4NwZYSPV4LQkrLCcEf89bqvJobvwSl
X-Gm-Gg: AZFdTZcwMOM5lx7yMa8P86f2Ar4GP+RRrbEXD0Ob34mucdV5M3SlsWd1U/bfwnFvVXc
	OB5uDiv0sZol0JNSEVTG5sg+C6coJOk8SeZN/X/433+kKvyicdSw9AANc1kSNI1JRST8pNGxC7+
	Q78QHgg/qlJg5cBdIQQQyDKxQk8EWGQ+nE1auZC7FUAImCMWwXw6qLRaDELHW3KXFY8F53g5rnd
	ddvYkVf5X7RUxXbN+umDS6ENfwFTULcqsiZ04koxNa+mrZ1ruhDobQDaQMNUVf3CocFgzcEMZSJ
	KC1lyB1YhnYo652J09WjHbzygHbXK8UlV8Xv2B70cTgdi+eLvtq8tvJofaCQjj12cfxmXgEjn4V
	wJxD1Cq2Rog44Pre/NDyRzbX+MxNNOMjB+dPT7+y7LxDjgVyz0llYRBo3gPOPyweN6Or6KjjtLP
	AnwA4XFRWem00aAfUCI1CgsAiLnmMX/Uh2Jo3mAtQkYIOlHr3G0ZN0h0m/3jeaI4LhRP4LNBg0E
	Q+vcavqAIfAdMyjL/R4f4++IYw9zBvmSxzjGO5nAVQJWE8ZghIB704s6JNLiqSiQGUbj2yP5ovz
	BQ5Pq0W04AJKAE/2uSbr95tovXa7MaRSmW/zsW9LqDHeRjBP1M/NEHZwRPFj9kNIwwu0YVhIzQa
	xxxTssCWefCCx2LO2nacg9Z0xnUt4EdqFXd+Kc33PnM6sonBNON3ClQf56LTaJ550tVSJIp5osR
	7SeF+6IYwoOYfn1dTNoHJt/cTxoMqna4EJewEkdvE3m9U3ms0uUkesBtRYTKi6d6404lgI1Mr/s
	/WL
X-Received: by 2002:a05:6870:e18f:b0:464:574:5b1 with SMTP id 586e51a60fabf-51219cd3feamr479158fac.7.1797654788148;
        Fri, 18 Dec 2026 20:33:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:52 -0700
Subject: [PATCH v18 02/15] serial: 8250_mtk: keep the APDMA receive ring
 private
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-2-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A UART receive interrupt can submit generic 8250 RX DMA while the
MediaTek driver already owns an APDMA ring descriptor. The generic
descriptor overwrites the private cookie and marks generic RX as
running. The next timeout or line status interrupt can then pause
and terminate APDMA under the UART spinlock, although this provider
waits for IRQ completion and may sleep.

Configure APDMA after startup acquires the channels. Enable TX on
its own until the first RX submission succeeds. Leave RX in PIO
mode during that interval and back off on repeated failures.

APDMA uses the address of the first TX descriptor as the base of its
ring. Keep the FIFO aligned at startup, including on resume where
the FIFO can still contain unsent data. Move those bytes to offset
zero in order instead of discarding them. Fall back to PIO if the
temporary buffer cannot be allocated.

On a failed rearm, keep the FIFO in DMA mode and mask receive
interrupts to avoid repeatedly servicing the same source. Track an
explicit stop_rx() separately from temporary masking. The line
status mask still includes DR after stop_rx(), so it cannot tell
a delayed retry whether to restart the receiver. Serialize submission,
retry and shutdown with completion and drain the retry before releasing
the channel.

APDMA reports a batch of bytes without status for each one. Applying
saved line status to the first byte can discard a good byte or
insert a spurious break. Account saved errors separately. Pass each
saved break to uart_handle_break() so that enabling UPF_SAK without
a termios change takes effect even while DMA is running. Gate UART
RX requests before switching to PIO when the input settings require
per-byte status.

An active ring can already contain older bytes even when the DMA
interrupt has not run. Drain the readable bytes under the port lock
after gating requests, before PIO reads the FIFO. Remember how much
of this descriptor has been delivered so a late callback or another
mode switch copies only new bytes. An idle descriptor may never
complete once requests are gated, so do not wait for its callback.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  13 ++
 drivers/tty/serial/8250/8250_dma.c  |   1 +
 drivers/tty/serial/8250/8250_mtk.c  | 315 +++++++++++++++++++++++++++++-------
 drivers/tty/serial/8250/8250_port.c |  28 ++--
 include/linux/serial_8250.h         |   1 +
 5 files changed, 289 insertions(+), 69 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index c3fef712d42a..26de0a64ba78 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -17,6 +17,7 @@
 struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
+	bool (*use_rx_pio)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
@@ -48,6 +49,8 @@ struct uart_8250_dma {
 	size_t			rx_size;
 	size_t			tx_size;
 
+	struct uart_8250_port	*port;
+
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
@@ -192,6 +195,16 @@ void serial8250_rpm_put(struct uart_8250_port *p);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
 	     serial8250_rpm_get(_T), serial8250_rpm_put(_T));
 
+/* Throttle, overrun backoff and half duplex only mask RX temporarily. */
+static inline void serial8250_mask_rx(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	guard(serial8250_rpm)(up);
+	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
+	serial_out(up, UART_IER, up->ier);
+}
+
 static inline u32 serial_dl_read(struct uart_8250_port *up)
 {
 	return up->dl_read(up);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ec4e69e5104e..ea488e4cd3b7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -311,6 +311,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	dma->port = p;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3b6444f42221..3913fb11959e 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -17,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_reg.h>
+#include <linux/slab.h>
 #include <linux/console.h>
 #include <linux/dma-mapping.h>
 #include <linux/tty.h>
@@ -65,6 +66,7 @@ enum dma_rx_status {
 	DMA_RX_START = 0,
 	DMA_RX_RUNNING = 1,
 	DMA_RX_SHUTDOWN = 2,
+	DMA_RX_PIO,
 };
 #endif
 
@@ -77,6 +79,10 @@ struct mtk8250_data {
 	struct uart_8250_dma	*dma;
 #ifdef CONFIG_SERIAL_8250_DMA
 	enum dma_rx_status	rx_status;
+	unsigned int		rx_delivered;
+	struct delayed_work	rx_retry;
+	unsigned long		rx_retry_delay;
+	u8			rx_masked;
 #endif
 	int			rx_wakeup_irq;
 };
@@ -91,122 +97,308 @@ enum {
 #ifdef CONFIG_SERIAL_8250_DMA
 static void mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+/* APDMA has no per-character status. Never tag an arbitrary ring byte. */
+static void mtk8250_rx_status(struct uart_8250_port *up)
+{
+	u16 status = up->lsr_saved_flags;
+
+	up->lsr_saved_flags &= ~UART_LSR_BRK_ERROR_BITS;
+	if (status & UART_LSR_BI) {
+		up->port.icount.brk++;
+		uart_handle_break(&up->port);
+	} else if (status & UART_LSR_PE) {
+		up->port.icount.parity++;
+	} else if (status & UART_LSR_FE) {
+		up->port.icount.frame++;
+	}
+	if (status & UART_LSR_OE)
+		up->port.icount.overrun++;
+}
+
+static void mtk8250_mask_rx_irq(struct uart_8250_port *up)
+{
+	struct mtk8250_data *data = up->port.private_data;
+
+	data->rx_masked |= up->ier & (UART_IER_RDI | UART_IER_RLSI);
+	up->ier &= ~data->rx_masked;
+	serial_out(up, UART_IER, serial_in(up, UART_IER) & ~data->rx_masked);
+}
+
+static void mtk8250_restore_rx_irq(struct uart_8250_port *up)
+{
+	struct mtk8250_data *data = up->port.private_data;
+
+	if (!data->rx_masked)
+		return;
+	if (!up->rx_stopped) {
+		up->ier |= data->rx_masked;
+		serial_out(up, UART_IER, serial_in(up, UART_IER) | data->rx_masked);
+	}
+	data->rx_masked = 0;
+}
+
+static void mtk8250_rx_drain(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
-	int copied, total, cnt;
-	unsigned char *ptr;
-	unsigned long flags;
+	unsigned int copied, total, pending, cnt;
+	u8 *buf = dma->rx_buf;
 
-	if (data->rx_status == DMA_RX_SHUTDOWN)
-		return;
-
-	uart_port_lock_irqsave(&up->port, &flags);
+	lockdep_assert_held_once(&up->port.lock);
 
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+	if (state.residue > dma->rx_size)
+		return;
 	total = dma->rx_size - state.residue;
-	cnt = total;
-
-	if ((data->rx_pos + cnt) > dma->rx_size)
-		cnt = dma->rx_size - data->rx_pos;
-
-	ptr = (unsigned char *)(data->rx_pos + dma->rx_buf);
-	copied = tty_insert_flip_string(tty_port, ptr, cnt);
-	data->rx_pos += cnt;
 
-	if (total > cnt) {
-		ptr = (unsigned char *)(dma->rx_buf);
-		cnt = total - cnt;
-		copied += tty_insert_flip_string(tty_port, ptr, cnt);
-		data->rx_pos = cnt;
+	/* The same descriptor can span several PIO intervals. */
+	if (total <= data->rx_delivered)
+		return;
+	pending = total - data->rx_delivered;
+	data->rx_delivered = total;
+	if (up->port.ignore_status_mask & UART_LSR_DR) {
+		data->rx_pos = (data->rx_pos + pending) % MTK_UART_RX_SIZE;
+		return;
 	}
 
+	cnt = min_t(unsigned int, pending, MTK_UART_RX_SIZE - data->rx_pos);
+	copied = tty_insert_flip_string(tty_port, buf + data->rx_pos, cnt);
+	if (pending > cnt)
+		copied += tty_insert_flip_string(tty_port, buf, pending - cnt);
+	data->rx_pos = (data->rx_pos + pending) % MTK_UART_RX_SIZE;
 	up->port.icount.rx += copied;
 
 	tty_flip_buffer_push(tty_port);
+}
 
-	mtk8250_rx_dma(up);
+static void mtk8250_dma_rx_complete(void *param)
+{
+	struct uart_8250_port *up = param;
+	struct uart_8250_dma *dma = up->dma;
+	struct mtk8250_data *data = up->port.private_data;
+
+	guard(uart_port_lock_check_sysrq_irqsave)(&up->port);
 
-	uart_port_unlock_irqrestore(&up->port, flags);
+	if (data->rx_status == DMA_RX_SHUTDOWN)
+		return;
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_rx_status(up);
+	mtk8250_rx_drain(up);
+	dma->rx_cookie = 0;
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_rx_dma(up);
 }
 
 static void mtk8250_rx_dma(struct uart_8250_port *up)
 {
 	struct uart_8250_dma *dma = up->dma;
+	struct mtk8250_data *data = up->port.private_data;
 	struct dma_async_tx_descriptor	*desc;
 
+	if (up->rx_stopped)
+		return;
+
+	/* A PIO interval can leave a descriptor posted with requests off. */
+	if (dma->rx_cookie)
+		goto enable;
+
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!desc) {
-		pr_err("failed to prepare rx slave single\n");
-		return;
+		dev_err_ratelimited(up->port.dev, "failed to prepare RX DMA\n");
+		goto retry;
 	}
 
 	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
+	if (dma_submit_error(dma->rx_cookie))
+		goto retry;
 
+	data->rx_delivered = 0;
 	dma_async_issue_pending(dma->rxchan);
+enable:
+	mtk8250_restore_rx_irq(up);
+	data->rx_retry_delay = 0;
+	if (data->rx_status == DMA_RX_START) {
+		serial_out(up, MTK_UART_DMA_EN,
+			   MTK_UART_DMA_EN_RX | MTK_UART_DMA_EN_TX);
+		data->rx_status = DMA_RX_RUNNING;
+	}
+	return;
+
+retry:
+	/* A stopped ring can leave a level interrupt asserted until rearm. */
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_mask_rx_irq(up);
+	dma->rx_cookie = 0;
+	data->rx_retry_delay = min(data->rx_retry_delay ?
+		data->rx_retry_delay * 2 : msecs_to_jiffies(10), HZ);
+	mod_delayed_work(system_freezable_wq, &data->rx_retry,
+			 data->rx_retry_delay);
 }
 
-static void mtk8250_dma_enable(struct uart_8250_port *up)
+static void mtk8250_rx_retry(struct work_struct *work)
+{
+	struct mtk8250_data *data = container_of(to_delayed_work(work),
+						 struct mtk8250_data, rx_retry);
+	struct uart_8250_port *up = data->dma->port;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	if ((data->rx_status == DMA_RX_START || data->rx_status == DMA_RX_RUNNING) &&
+	    !up->dma->rx_cookie)
+		mtk8250_rx_dma(up);
+}
+
+static bool mtk8250_use_rx_pio(struct uart_8250_port *up)
 {
-	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
-	int lcr = serial_in(up, UART_LCR);
 
-	if (data->rx_status != DMA_RX_START)
+	/* A failed rearm does not switch the UART to PIO. */
+	lockdep_assert_held_once(&up->port.lock);
+	if (up->rx_stopped)
+		return false;
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_rx_status(up);
+
+	return data->rx_status == DMA_RX_START || data->rx_status == DMA_RX_PIO;
+}
+
+static bool mtk8250_needs_pio(struct uart_port *port, const struct ktermios *termios)
+{
+	return uart_console(port) || !(termios->c_cflag & CREAD) ||
+	       (termios->c_iflag & (IGNBRK | BRKINT | PARMRK | INPCK | IGNPAR));
+}
+
+static void mtk8250_rx_mode(struct uart_8250_port *up, bool pio)
+{
+	struct mtk8250_data *data = up->port.private_data;
+
+	lockdep_assert_held_once(&up->port.lock);
+	if (!up->dma || !up->dma->rxchan || data->rx_status == DMA_RX_SHUTDOWN)
 		return;
 
+	if (pio) {
+		if (data->rx_status == DMA_RX_RUNNING) {
+			/*
+			 * Gate requests before sampling the ring. Bytes can
+			 * precede the DMA IRQ and must precede any RBR reads.
+			 */
+			serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_TX);
+			serial_in(up, MTK_UART_DMA_EN);
+			mtk8250_rx_status(up);
+			if (up->dma->rx_cookie)
+				mtk8250_rx_drain(up);
+		}
+		data->rx_status = DMA_RX_PIO;
+		mtk8250_restore_rx_irq(up);
+	} else if (data->rx_status == DMA_RX_PIO) {
+		data->rx_status = DMA_RX_START;
+		mtk8250_rx_dma(up);
+	}
+}
+
+/*
+ * APDMA takes the first TX descriptor's address as the base of a full
+ * UART_XMIT_SIZE ring. On resume even an empty FIFO can have a nonzero
+ * output offset. Rebase it before mapping, preserving any unsent bytes.
+ */
+static int mtk8250_realign_tx(struct uart_port *port)
+{
+	struct tty_port *tport = &port->state->port;
+	u8 *buf;
+	unsigned int count;
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (kfifo_is_empty(&tport->xmit_fifo)) {
+			kfifo_reset(&tport->xmit_fifo);
+			return 0;
+		}
+	}
+
+	buf = kmalloc(UART_XMIT_SIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		count = kfifo_out_peek(&tport->xmit_fifo, buf, UART_XMIT_SIZE);
+		kfifo_reset(&tport->xmit_fifo);
+		kfifo_in(&tport->xmit_fifo, buf, count);
+	}
+	kfree(buf);
+	return 0;
+}
+
+static int mtk8250_dma_enable(struct uart_8250_port *up)
+{
+	struct uart_8250_dma *dma = up->dma;
+	struct mtk8250_data *data = up->port.private_data;
+	int ret, lcr;
+
 	dma->rxconf.src_port_window_size	= dma->rx_size;
 	dma->rxconf.src_addr				= dma->rx_addr;
 
 	dma->txconf.dst_port_window_size	= UART_XMIT_SIZE;
 	dma->txconf.dst_addr				= dma->tx_addr;
 
+	ret = dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	if (ret)
+		return ret;
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	lcr = serial_in(up, UART_LCR);
 	serial_out(up, UART_FCR, UART_FCR_ENABLE_FIFO | UART_FCR_CLEAR_RCVR |
 		UART_FCR_CLEAR_XMIT);
-	serial_out(up, MTK_UART_DMA_EN,
-		   MTK_UART_DMA_EN_RX | MTK_UART_DMA_EN_TX);
 
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	serial_out(up, MTK_UART_EFR, UART_EFR_ECB);
 	serial_out(up, UART_LCR, lcr);
 
-	if (dmaengine_slave_config(dma->rxchan, &dma->rxconf) != 0)
-		pr_err("failed to configure rx dma channel\n");
-	if (dmaengine_slave_config(dma->txchan, &dma->txconf) != 0)
-		pr_err("failed to configure tx dma channel\n");
-
-	data->rx_status = DMA_RX_RUNNING;
+	/* A failed first RX submission leaves TX working and RX in PIO. */
+	serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_TX);
+	data->rx_retry_delay = 0;
 	data->rx_pos = 0;
-	mtk8250_rx_dma(up);
+	data->rx_masked = 0;
+	dma->rx_cookie = 0;
+	data->rx_status = DMA_RX_PIO;
+	return 0;
 }
 #endif
 
 static int mtk8250_startup(struct uart_port *port)
 {
+	int ret;
 #ifdef CONFIG_SERIAL_8250_DMA
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct mtk8250_data *data = port->private_data;
 
-	/* disable DMA for console */
-	if (uart_console(port))
-		up->dma = NULL;
-
 	if (up->dma) {
-		data->rx_status = DMA_RX_START;
-		kfifo_reset(&port->state->port.xmit_fifo);
+		/* A previous open may have left DMA requests enabled. */
+		serial_out(up, MTK_UART_DMA_EN, 0);
+		data->rx_status = DMA_RX_PIO;
+		/* As with channel allocation failure, keep the port usable in PIO. */
+		if (!uart_console(port) && mtk8250_realign_tx(port))
+			up->dma = NULL;
 	}
 #endif
 	memset(&port->icount, 0, sizeof(port->icount));
 
-	return serial8250_do_startup(port);
+	ret = serial8250_do_startup(port);
+#ifdef CONFIG_SERIAL_8250_DMA
+	/* Only startup acquires channels; console setup and polling do not. */
+	if (!ret && up->dma) {
+		ret = mtk8250_dma_enable(up);
+		if (ret)
+			serial8250_do_shutdown(port);
+	}
+#endif
+	return ret;
 }
 
 static void mtk8250_shutdown(struct uart_port *port)
@@ -216,8 +408,11 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
-		data->rx_status = DMA_RX_SHUTDOWN;
+	if (data->dma) {
+		scoped_guard(uart_port_lock_irqsave, port)
+			data->rx_status = DMA_RX_SHUTDOWN;
+		cancel_delayed_work_sync(&data->rx_retry);
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -319,17 +514,6 @@ mtk8250_set_termios(struct uart_port *port, struct ktermios *termios,
 	unsigned long flags;
 	int mode;
 
-#ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma) {
-		if (uart_console(port)) {
-			devm_kfree(up->port.dev, up->dma);
-			up->dma = NULL;
-		} else {
-			mtk8250_dma_enable(up);
-		}
-	}
-#endif
-
 	/*
 	 * Store the requested baud rate before calling the generic 8250
 	 * set_termios method. Standard 8250 port expects bauds to be
@@ -341,6 +525,13 @@ mtk8250_set_termios(struct uart_port *port, struct ktermios *termios,
 	 */
 	baud = tty_termios_baud_rate(termios);
 
+#ifdef CONFIG_SERIAL_8250_DMA
+	/* Gate RX before installing masks that require byte-level status. */
+	if (mtk8250_needs_pio(port, termios)) {
+		guard(uart_port_lock_irqsave)(port);
+		mtk8250_rx_mode(up, true);
+	}
+#endif
 	serial8250_do_set_termios(port, termios, NULL);
 
 	tty_termios_encode_baud_rate(termios, baud, baud);
@@ -417,6 +608,10 @@ mtk8250_set_termios(struct uart_port *port, struct ktermios *termios,
 	else
 		mode = MTK_UART_FC_NONE;
 
+#ifdef CONFIG_SERIAL_8250_DMA
+	if (!mtk8250_needs_pio(port, termios))
+		mtk8250_rx_mode(up, false);
+#endif
 	mtk8250_set_flow_ctrl(up, mode);
 
 	if (uart_console(port))
@@ -507,6 +702,8 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		INIT_DELAYED_WORK(&data->rx_retry, mtk8250_rx_retry);
+		data->dma->use_rx_pio = mtk8250_use_rx_pio;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5647ea54d585..625a5bbd155c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1273,13 +1273,8 @@ static void serial8250_stop_rx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
-	/* Port locked to synchronize UART_IER access against the console. */
-	lockdep_assert_held_once(&port->lock);
-
-	guard(serial8250_rpm)(up);
-
-	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_port_out(port, UART_IER, up->ier);
+	up->rx_stopped = true;
+	serial8250_mask_rx(up);
 }
 
 /**
@@ -1478,7 +1473,7 @@ void serial8250_em485_start_tx(struct uart_8250_port *up, bool toggle_ier)
 	unsigned char mcr = serial8250_in_MCR(up);
 
 	if (!(up->port.rs485.flags & SER_RS485_RX_DURING_TX) && toggle_ier)
-		serial8250_stop_rx(&up->port);
+		serial8250_mask_rx(up);
 
 	if (up->port.rs485.flags & SER_RS485_RTS_ON_SEND)
 		mcr |= UART_MCR_RTS;
@@ -1773,6 +1768,10 @@ EXPORT_SYMBOL_GPL(serial8250_modem_status);
 
 static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
 {
+	/* Private rings also own timeout and line status interrupts. */
+	if (up->dma->use_rx_pio)
+		return up->dma->use_rx_pio(up);
+
 	switch (iir & 0x3f) {
 	case UART_IIR_THRI:
 		/*
@@ -2416,9 +2415,18 @@ EXPORT_SYMBOL_GPL(serial8250_do_startup);
 
 static int serial8250_startup(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	int ret;
+
 	if (port->startup)
-		return port->startup(port);
-	return serial8250_do_startup(port);
+		ret = port->startup(port);
+	else
+		ret = serial8250_do_startup(port);
+	if (!ret) {
+		guard(uart_port_lock_irqsave)(port);
+		up->rx_stopped = false;
+	}
+	return ret;
 }
 
 void serial8250_do_shutdown(struct uart_port *port)
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d55bce4d4709..925657257825 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -133,6 +133,7 @@ struct uart_8250_port {
 	unsigned char		mcr;
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
+	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend
 						 */

-- 
2.53.0

