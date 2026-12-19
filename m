Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654794;
	b=YraV7o0kCsh/4QnBel2BSYepy+pRHyoYkGIDXYMzis9f744l0UA0pFC+V3liK+DJ4iRx
	 1sLatiU8Ksxh5aWfDe/XPjnP2c9cci3Mtgug6ubO9iRdcKzIkj50a6wFAOk7tcC7wyXW8
	 KtC7+osONIwLIIF2/wKy2Dyn+ZHaJ7dFMU9oZJwLB+DAE/0nCAs5C/weNzwUq4mYbBIZQ
	 TuWW84Ue3X49XSzro0bkHE6RVNjONkWqzanVGGINyxA1XpuiXdUdAX/vS3xp+anz8N/qh
	 3N+4yy0qLoERqV4/kufnkPmJrLaU6WarsZyvVFMvk5uqsFpZyJeofGIqmxBd9Psorxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LfdAcRd+GWS7WF2Zkqp0RXyqYNWzlSHQdBAu69tvvOY=;
	b=ShqOF/yDsImTa4aFCNmUy3H+MrDuah2qw7ofSnpjnAuiidSWnsB82m6HSeksyZWDp5wV
	 X/U0Dvu2X7neZ/yF4EkaQx/HEaKiVLHpH0Wqf+yk97tAb6uKtjAsf+0QiQ+mN3Y7i11xQ
	 vkHEk2rPUjExid1aS6BleEdATPagMb90YRkPDfWrl5SnK2HLLKu3hl7fSFxoDolc7+woB
	 Kuw7qsac17W8EtS+rxfSc9EeYl2L8uCW5TiG0sUteEb9BBdu3UDvwY6QtXOk7r9sZrItp
	 wFejOTHlAr/uQxS24YtDmfd8f/PasSExmJDlEZnTfj6o9/eOFVE3etzjG5vYbA5n/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMuNHbYl;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF80A606A33A
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 04:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF80A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMuNHbYl
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso1657243fac.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 20:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654793; x=1798259593; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfdAcRd+GWS7WF2Zkqp0RXyqYNWzlSHQdBAu69tvvOY=;
        b=mMuNHbYlN1X5CJHYnIgGZRFrR+W+2wvqBrhfeGZwYNntjr6X/qMsBdMiyHGFohyGSH
         nmRKhGfXKKMuaOXjrhgrjDWUp0MzpYDTtu4fUMrFM59I1sZWUlDlhqbULGMLzaiHWeiz
         CLmTI4r8vbOuI4RsI3fU/LG9Gzd1dTzAhNRAPbTyTiBr3+JoxrQsOy4Eh5+rNU6qBZvp
         VeEVh2ejgdbv3VqX0GJF8LpwN7Wl5KzfeIW3AlgjM/gluua2ICTyJkdlp13qVIGrY+/G
         lObMcVICQrdvMcBEl8AoCc6vuuyGnsJ2OLxrIL/0Nl8DnK5TdvsDDHm91GwWy10WrnyG
         v3AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654793; x=1798259593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfdAcRd+GWS7WF2Zkqp0RXyqYNWzlSHQdBAu69tvvOY=;
        b=SLEkpE8yZnvZz5uqaO7tyVGgk7PaBh0NmqViEEd0tdwdI7rMVioHu4hSmehPJwUs4r
         Gw/Lv1PvHyldLya1H5r8THYz+kdRGdjMTFCjd1yK7lUNsNZFtW7zsxzs8naEYeqbdoRg
         jH1dgzqGxn6tf2kVaPmEizUNzJyzR+F6oom750LDpu/YJhqWxqdRLIRk6waAEKSk+9BE
         MJSM4UOJsMPYHEOLEZKHbCrU1mX9CJe4mPiok6d9TvONjFDCJuyKMpyOCFqkNIedtB2M
         QEchaKG3bQ0mzz9+Stiku+Sn5kqCBoMK4bN4mSV0qoSSN4Pn11BsVvjywQzsPcDqmbHk
         ydXg==
X-Forwarded-Encrypted: i=1; AL+hErEjtoG5PU5XZ4EMVFiSr5iKCceamvh/ZnNkelu4+eJR9rfb4wDmsEWlM00t+/01I8C8QWjcsHneqqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoOnhSAgWzrBKojoe1OAhvnmqZ7/XGCqH8P1E7niNW/0zdRvGu
	Yn++6MZg/t0geH7w972sFDi73yn64vZzJnzpF0xQNT0t62i5THX6Ragw
X-Gm-Gg: AZFdTZdskgBsa56+hNuYHsdPLoJ9sCNsAiAWGULhSE9oFcuPguSBv9gkKw9yzn1vxZG
	yy7NlVHDLHxFNU/qNxx2SOvd2sS7J/w5a7Whgw8h8bKAMrx2KE+E+Shw7frkMuryZaVAFzgFUn0
	No/GX3v3tSJNmeas+3akCzPyP6sYQhanyq0tnAr0fD5DFJnqDp97f7Fk3v9/yFsfpvVMnBCwVG/
	uWXh0iv1/6i6dmSmFJIiM4kS4APH8Qkg2B7RQRbAEHRaZXj2tRerA4W5t7Q8LIfgqxNhWJOTPtB
	GdnqqD3F2N9KEDjhuh+WAx5MBQL1ofSDlrNMZmlMPKxiQdbCQBIQ70BM8uM+bADNXDZQ+ublwEs
	RMHnqVFbX/FlazjEeAdL4TTgbZN0MBfikcjuaoEdbviMSyKo7XCJ8FMPerIYUyLJM5/PPa0e11G
	zhFqDLfuUOjL9zRG6Gdyje4PhnQ7iqb7OAS0qOiVa/vvWhlbFLhvqQOUgsnibxZCRS7NpMMcwY8
	v0q+gc7s9jFlEz6yO97WzrrS7dWOQMDnhz5qBiy/82xhd/mNEw2iL8LY48KxFITHPYABThfh+sx
	lJOQlqriMgyAeVFOFV3mXweX9jfpsbVH8xXWqSGRgpN7ZzHcF5Po/Y0ik8/agEoZB5XBz5JsmsC
	2oPsVdbOJCUmFISwugMyB6IGjpQPo75JB2JGGCEFpiopajfatNAf5aOGWSGYSKtEc0FDFqsg3vl
	TTKjFnUCjGOL0I8xJUpYLf6jL4k+42OCUyfidQFqH50uxSGemuimVrwfsGbeEi5iIl3JI19dedx
	Pu1
X-Received: by 2002:a05:6870:8086:b0:4f3:4881:9d1 with SMTP id 586e51a60fabf-5121f3e3cc3mr457321fac.25.1797654792804;
        Fri, 18 Dec 2026 20:33:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:54 -0700
Subject: [PATCH v18 04/15] serial: 8250: keep RS-485 direction through TX
 DMA completion and flush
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-4-02f62c3f636f@gmail.com>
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

A flow stop can switch an RS-485 port to receive while DMA can still
refill the UART. Conversely, flushing the transmit queue can leave
the port in transmit mode indefinitely if cancellation suppresses
the callback that requests the final TX interrupt. On DesignWare
ports, a termios change after a flush can accept a new baud rate
without programming its divisor if TX DMA could not be paused.

Wait for DMA to finish before checking the transmitter and starting
the post-send delay. Do not extend an existing delay on repeated
stops. After an asynchronous flush, synchronize the cancelled transfer
in a worker outside the port lock. Block new DMA until then and drain
the worker before releasing the channel.

Pause TX DMA before cancelling it when supported. On DesignWare ports,
this keeps DMA off THR while DLAB selects the divisor registers. If
pausing fails, retain the old termios settings while the transfer
can still write to THR. Check under the port lock before programming
the divisor so that set_termios() need not wait for the worker.
Break control cannot wait with the port locked. Remember an LCR write
rejected during cancellation and replay the current shadow when the
channel drains.

Route restarts through the port's start_tx() callback so new data
respects the current RS-485 direction and pre-send delay. If there is
nothing to send, arrange a final TX interrupt to finish the transfer.
Apply the TXEN workaround when enabling that interrupt, including
after a flush or a delayed start that has nothing left to send.

On OMAP, request that interrupt for software RS-485 even without
runtime PM. Keep servicing it while the shift register drains. Apply
deferred register changes without dropping RTS back to its idle level
and wait for running IRQ handlers before releasing DMA.

Fixes: a26503092c75 ("serial: 8250_dma: terminate correct DMA in tx_dma_flush()")
Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: John Keeping <jkeeping@inmusicbrands.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 47 +++++++++++++++++++++--
 drivers/tty/serial/8250/8250_dma.c  | 63 +++++++++++++++++++++++-------
 drivers/tty/serial/8250/8250_dw.c   | 27 ++++++++++++-
 drivers/tty/serial/8250/8250_omap.c | 76 ++++++++++++++++++-------------------
 drivers/tty/serial/8250/8250_port.c | 47 +++++++++++++++++------
 5 files changed, 193 insertions(+), 67 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index ab38aa540f8a..b879d7fa5c1e 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -20,6 +20,7 @@ struct uart_8250_dma {
 	int (*rx_dma)(struct uart_8250_port *p);
 	bool (*use_rx_pio)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
+	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
 	/* Filter function */
@@ -52,11 +53,14 @@ struct uart_8250_dma {
 	size_t			tx_size;
 
 	struct uart_8250_port	*port;
+	struct work_struct	tx_flush_work;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
+	bool			tx_terminating;
+	bool			tx_paused_for_flush;
 	bool			shutting_down;
 };
 
@@ -231,16 +235,19 @@ static inline void serial_dl_write(struct uart_8250_port *up, u32 value)
 	up->dl_write(up, value);
 }
 
-static inline bool serial8250_set_THRI(struct uart_8250_port *up)
+static inline void serial8250_set_THRI(struct uart_8250_port *up)
 {
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&up->port.lock);
 
 	if (up->ier & UART_IER_THRI)
-		return false;
+		return;
 	up->ier |= UART_IER_THRI;
 	serial_out(up, UART_IER, up->ier);
-	return true;
+
+	/* Some UARTs miss the interrupt if THRE is already asserted. */
+	if ((up->bugs & UART_BUG_TXEN) && (serial_lsr_in(up) & UART_LSR_THRE))
+		serial8250_tx_chars(up);
 }
 
 static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
@@ -423,7 +430,39 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 
-	return dma && dma->tx_running;
+	return dma && (dma->tx_running || dma->tx_terminating);
+}
+
+/* Called with the port locked after DMA completion or cancellation. */
+static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
+					     bool force_thri)
+{
+	struct uart_8250_em485 *em485 = p->em485;
+	struct uart_port *port = &p->port;
+
+	if (p->dma->shutting_down)
+		return;
+
+	/* Apply deferred register changes even if TX stays idle. */
+	if (p->dma->finish_tx_dma)
+		p->dma->finish_tx_dma(p);
+
+	/*
+	 * RS-485 may have been reconfigured since the previous transfer.
+	 * Leave a pending start to the timer, otherwise use the current
+	 * direction and pre-send delay for any new data.
+	 */
+	if (em485 && em485->active_timer == &em485->start_tx_timer)
+		return;
+
+	if (port->x_char || (!uart_tx_stopped(port) &&
+			     !kfifo_is_empty(&port->state->port.xmit_fifo))) {
+		port->ops->start_tx(port);
+		return;
+	}
+
+	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
+		serial8250_set_THRI(p);
 }
 
 static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 88e531cd5f05..c0820bf2ed29 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -17,13 +17,15 @@ static void __dma_tx_complete(void *param)
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	unsigned long	flags;
-	int		ret;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	uart_port_lock_irqsave(&p->port, &flags);
 
+	if (dma->tx_terminating)
+		goto out;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -31,12 +33,7 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down)
-		goto out;
-
-	ret = serial8250_tx_dma(p);
-	if (ret || !dma->tx_running)
-		serial8250_set_THRI(p);
+	serial8250_tx_dma_restart(p, true);
 
 out:
 	uart_port_unlock_irqrestore(&p->port, flags);
@@ -123,7 +120,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
-	if (dma->shutting_down)
+	if (dma->shutting_down || dma->tx_terminating)
 		return 0;
 
 	if (dma->tx_running) {
@@ -137,10 +134,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		uart_xchar_out(up, UART_TX);
 	}
 
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
-		/* We have been called from __dma_tx_complete() */
-		return 0;
-	}
+	/* A delayed start can expire after TX is stopped or emptied. */
+	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo))
+		return p->em485 ? -EBUSY : 0;
 
 	/* The RZ/N1 UART signals the end of one DMA block at a time. */
 	nents = dma->txconf.device_fc ? 1 : ARRAY_SIZE(sgl);
@@ -179,9 +175,25 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+static void serial8250_tx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(work, struct uart_8250_dma, tx_flush_work);
+	struct uart_8250_port *p = dma->port;
+
+	dmaengine_synchronize(dma->txchan);
+
+	guard(serial8250_rpm)(p);
+	guard(uart_port_lock_irqsave)(&p->port);
+	dma->tx_terminating = false;
+	dma->tx_paused_for_flush = false;
+	serial8250_tx_dma_restart(p, true);
+}
+
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	bool paused;
+	int ret;
 
 	if (!dma->tx_running)
 		return;
@@ -196,6 +208,28 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
+	if (p->em485 && !dma->shutting_down) {
+		/* A paused channel cannot write THR while DLAB selects DLL. */
+		paused = !dmaengine_pause(dma->txchan);
+
+		/*
+		 * Cancellation can suppress the callback that requests the
+		 * final TX interrupt. Don't change direction or submit more
+		 * data until DMA can no longer refill the FIFO.
+		 */
+		ret = dmaengine_terminate_async(dma->txchan);
+		if (ret) {
+			if (paused)
+				dmaengine_resume(dma->txchan);
+			return;
+		}
+		dma->tx_running = 0;
+		dma->tx_paused_for_flush = paused;
+		dma->tx_terminating = true;
+		schedule_work(&dma->tx_flush_work);
+		return;
+	}
+
 	dmaengine_terminate_async(dma->txchan);
 
 	/*
@@ -343,9 +377,10 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	dma->port = p;
+	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
 	scoped_guard(uart_port_lock_irqsave, &p->port)
 		dma->shutting_down = false;
-	dma->port = p;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
@@ -364,6 +399,8 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	flush_work(&dma->tx_flush_work);
+
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
 	dma->rx_running = 0;
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 0723f224aae6..d795a8f0bebe 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -93,6 +93,7 @@ struct dw8250_data {
 
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
+	unsigned int		lcr_pending:1;
 
 	u8			no_int_count;
 };
@@ -153,6 +154,11 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	lockdep_assert_held_once(&p->lock);
 
+	/* An unpaused cancelled transfer can still write to THR. */
+	if (up->dma && up->dma->tx_terminating &&
+	    !up->dma->tx_paused_for_flush)
+		return -EBUSY;
+
 	if (d->uart_16550_compatible)
 		return 0;
 
@@ -227,6 +233,18 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 	dw8250_idle_exit(p);
 }
 
+static void dw8250_restore_pending(struct uart_8250_port *up)
+{
+	struct uart_port *p = &up->port;
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+
+	if (d->lcr_pending) {
+		serial_port_out(p, UART_LCR, up->lcr);
+		if (!((serial_port_in(p, UART_LCR) ^ up->lcr) & ~UART_LCR_SPAR))
+			d->lcr_pending = false;
+	}
+}
+
 /*
  * This function is being called as part of the uart_port::serial_out()
  * routine. Hence, special care must be taken when serial_port_out() or
@@ -252,8 +270,14 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 		goto write_err;
 
 	ret = dw8250_idle_enter(p);
-	if (ret < 0)
+	if (ret < 0) {
+		struct uart_8250_port *up = up_to_u8250p(p);
+
+		/* Break control cannot wait for an unpaused TX cancellation. */
+		if (value == up->lcr && up->dma && up->dma->tx_terminating)
+			d->lcr_pending = true;
 		goto write_err;
+	}
 
 	serial_port_out(p, UART_LCR, value);
 	dw8250_idle_exit(p);
@@ -896,6 +920,7 @@ static int dw8250_probe(struct platform_device *pdev)
 		p->shutdown = dw8250_shutdown;
 	}
 
+	data->data.dma.finish_tx_dma = dw8250_restore_pending;
 	dw8250_setup_dma_filter(p, data);
 
 	if (data->pdata && data->pdata->setup)
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8f7b3751d35..019bf0346c8a 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -297,13 +297,14 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 	struct omap8250_priv *priv = port->private_data;
-	struct uart_8250_dma	*dma = up->dma;
+	unsigned int mctrl = port->mctrl;
+	bool transmitting = up->em485 && !up->em485->tx_stopped;
 	u8 mcr = serial8250_in_MCR(up);
 
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (dma && dma->tx_running) {
+	if (serial8250_tx_dma_running(up)) {
 		/*
 		 * TCSANOW requests the change to occur immediately however if
 		 * we have a TX-DMA operation in progress then it has been
@@ -352,11 +353,18 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 
 	omap8250_update_mdr1(up, priv);
 
-	__omap8250_set_mctrl(port, port->mctrl);
+	/* A deferred restore can precede the final RS-485 stop. */
+	if (transmitting) {
+		if (port->rs485.flags & SER_RS485_RTS_ON_SEND)
+			mctrl |= TIOCM_RTS;
+		else
+			mctrl &= ~TIOCM_RTS;
+	}
+	__omap8250_set_mctrl(port, mctrl);
 
 	serial_out(up, UART_OMAP_MDR3, priv->mdr3);
 
-	if (port->rs485.flags & SER_RS485_ENABLED &&
+	if (!transmitting && (port->rs485.flags & SER_RS485_ENABLED) &&
 	    port->rs485_config == serial8250_em485_config)
 		serial8250_em485_stop_tx(up, true);
 }
@@ -782,6 +790,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 		if (up->dma) {
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
+			priv->delayed_restore = 0;
 			if (keep_rx)
 				omap_8250_rx_dma_flush(up);
 			else
@@ -791,7 +800,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	disable_irq(port->irq);
 
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (priv->habit & UART_HAS_RHR_IT_DIS)
@@ -1088,19 +1097,30 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
+static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
+{
+	struct omap8250_priv *priv = p->port.private_data;
+
+	if (priv->delayed_restore) {
+		priv->delayed_restore = 0;
+		omap8250_restore_regs(p);
+	}
+}
+
 static void omap_8250_dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	bool			en_thri = false;
-	struct omap8250_priv	*priv = p->port.private_data;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
+	if (dma->tx_terminating)
+		return;
+
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -1108,30 +1128,7 @@ static void omap_8250_dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	if (dma->shutting_down) {
-		priv->delayed_restore = 0;
-		return;
-	}
-
-	if (priv->delayed_restore) {
-		priv->delayed_restore = 0;
-		omap8250_restore_regs(p);
-	}
-
-	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
-		int ret;
-
-		ret = omap_8250_tx_dma(p);
-		if (ret)
-			en_thri = true;
-	} else if (p->capabilities & UART_CAP_RPM) {
-		en_thri = true;
-	}
-
-	if (en_thri) {
-		dma->tx_err = 1;
-		serial8250_set_THRI(p);
-	}
+	serial8250_tx_dma_restart(p, false);
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p)
@@ -1144,16 +1141,17 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->shutting_down || dma->tx_running)
+	if (dma->shutting_down || serial8250_tx_dma_running(p))
 		return 0;
-	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
+	omap_8250_finish_tx_dma(p);
+
+	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 		/*
-		 * Even if no data, we need to return an error for the two cases
-		 * below so serial8250_tx_chars() is invoked and properly clears
-		 * THRI and/or runtime suspend.
+		 * Let serial8250_tx_chars() finish a PIO retry, switch
+		 * RS-485 direction or release the TX runtime PM reference.
 		 */
-		if (dma->tx_err || p->capabilities & UART_CAP_RPM) {
+		if (dma->tx_err || p->em485 || (p->capabilities & UART_CAP_RPM)) {
 			ret = -EBUSY;
 			goto err;
 		}
@@ -1335,7 +1333,8 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 	}
 
 	serial8250_modem_status(up);
-	if (status & UART_LSR_THRE && up->dma->tx_err) {
+	/* RS-485 can leave THRI enabled until the shifter is empty. */
+	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
 		if (uart_tx_stopped(port) ||
 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
 			up->dma->tx_err = 0;
@@ -1579,6 +1578,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 		dma->fn = the_no_dma_filter_fn;
 		dma->tx_dma = omap_8250_tx_dma;
+		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
 		if (pdata)
 			dma_params = pdata->dma_params;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index c53ac35d9e15..32935123aac9 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1382,10 +1382,17 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
-	if (em485) {
-		u16 lsr = serial_lsr_in(p);
+	/* A repeated stop must not start or extend a post-send delay. */
+	if (em485 && !em485->tx_stopped &&
+	    em485->active_timer != &em485->stop_tx_timer) {
 		u64 stop_delay = 0;
+		u16 lsr;
+
+		/* DMA can still refill an empty transmitter. */
+		if (serial8250_tx_dma_running(p))
+			return;
 
+		lsr = serial_lsr_in(p);
 		if (!(lsr & UART_LSR_THRE))
 			return;
 		/*
@@ -1439,14 +1446,7 @@ static inline void __start_tx(struct uart_port *port)
 	if (up->dma && !up->dma->tx_dma(up))
 		return;
 
-	if (serial8250_set_THRI(up)) {
-		if (up->bugs & UART_BUG_TXEN) {
-			u16 lsr = serial_lsr_in(up);
-
-			if (lsr & UART_LSR_THRE)
-				serial8250_tx_chars(up);
-		}
-	}
+	serial8250_set_THRI(up);
 
 	/*
 	 * Re-enable the transmitter if we disabled it.
@@ -2833,12 +2833,30 @@ static void serial8250_set_fcr(struct uart_port *port, struct ktermios *termios)
 	serial_port_out(port, UART_FCR, up->fcr);
 }
 
+/* Keep the settings still used by the UART when DMA prevents a change. */
+static void serial8250_restore_termios(struct ktermios *termios,
+				       const struct ktermios *old)
+{
+	tcflag_t mask = IGNBRK | BRKINT | IGNPAR | PARMRK | INPCK | IXON | IXOFF | IXANY;
+
+	if (!old)
+		return;
+
+	tty_termios_copy_hw(termios, old);
+	termios->c_cflag = (termios->c_cflag & HUPCL) | (old->c_cflag & ~HUPCL);
+	termios->c_iflag = (termios->c_iflag & ~mask) | (old->c_iflag & mask);
+	termios->c_cc[VSTART] = old->c_cc[VSTART];
+	termios->c_cc[VSTOP] = old->c_cc[VSTOP];
+}
+
 void
 serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 		          const struct ktermios *old)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_dma *dma;
 	unsigned int baud, quot, frac = 0;
+	unsigned long flags;
 	u8 lcr;
 
 	serial8250_set_mini(port, termios);
@@ -2852,7 +2870,13 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(serial8250_rpm, up) {
-		guard(uart_port_lock_irqsave)(port);
+		uart_port_lock_irqsave(port, &flags);
+		dma = up->dma;
+		if (dma && dma->tx_terminating && !dma->tx_paused_for_flush) {
+			uart_port_unlock_irqrestore(port, flags);
+			serial8250_restore_termios(termios, old);
+			return;
+		}
 
 		up->lcr = lcr;
 		serial8250_set_trigger_for_slow_speed(port, termios, baud);
@@ -2870,6 +2894,7 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 			port->mctrl |= TIOCM_RTS;
 		}
 		serial8250_set_mctrl(port, port->mctrl);
+		uart_port_unlock_irqrestore(port, flags);
 	}
 
 	/* Don't rewrite B0 */

-- 
2.53.0

