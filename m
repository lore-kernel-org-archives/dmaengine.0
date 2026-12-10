Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937979;
	b=LvQ7FznSQqjho5sE6W/7fQ0BHoKO7qQFm7eWEPzR89g80RdKyNB7QPc/qjcYFfopZrSx
	 I+dC0HgfJ0nHXLiRHMUxe8SCbAkT7AoNm36klOxNUmbP9j8HOKk6xomLWG8DOrhWrZY13
	 BIRqOA/OOx1g5MWI5pOGrTa5WN+QNW3fo8B7quhGuBn59IFXBF/ERDIG6196cSCaz5FGs
	 x2dd0DXOSDosMD+MDf3l5vFaBydXYOoE1eLD90IKCaTs+gSgAc8YcZ4A7HLWLSCKB7Czo
	 kWNhLhC9jGBM4J84eczOvPIE1LBr80hT2n59bDDuK0Ai2TrnZOwXVkX6X2QANnULuxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937979;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tlZiGrTksABE418C2VFB1IcYsm5FV2Ha7PkZWGLRyJw=;
	b=on9YLkwib6NaLIsXbQr2eb5l0CSokeMj6wDalooOAY2evOchcUpJGMMkcFa6wMw3AhZv
	 bnXBxmxVM8rcrCJxxdd9alStwiPPDxJZOlqSUcHpwb06cUdwF11zFdT7lxsDfKgzJ3dOl
	 OswwpJV4enYblfIGlv1bMwSbjUxKZOuKDvw2vZAkMun3l+P1a3YLKxMvLKd80rb0Xxr2y
	 8VibmfvpGBnD1WAGBg4KMhljd1ago/v3yTgapERv1/Fvckje2QjpWDCXXWNyKG3LARo3X
	 S6y8vMrCSHuMtwT+esNl78dgtwALUmBSwEj68vK2pXVpJ8rjQFiJIBzPMIZ3BeGsIJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=YyiT6rhx;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=WtDz+44O;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E75E60A263D;
	Thu, 10 Dec 2026 21:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E75E60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=YyiT6rhx;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=WtDz+44O
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937972; bh=tlZiGrTksABE418C2VFB1Ic
	Ysm5FV2Ha7PkZWGLRyJw=; b=YyiT6rhxyBBOb/NMT+ASsGwxS8ux5xSwFTBLL9of/Uvu+ISoI7
	OAJanLd+0jfn5bLLQ09ticIxtg95pktyHDDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937972; bh=tlZiGrTksABE418C2VFB1Ic
	Ysm5FV2Ha7PkZWGLRyJw=; b=WtDz+44OSbmsOHpwG/AsQTBA4cAh7jh4P0CFtKMh5mjvhBJ4c2
	EjIXzejHjSrbeXNrJk7k3/ec2VZxUEwoUj8CFkEw4QTCevBJy4a+TbUYmrlHr6tBGRT4WYi91OB
	JW35c1aTeR7ZlbeGyNM2wrXRn5oIr5u1KAOXeFnIYZkKGeWhY3Sx1kVmzYdJc43NtXTEdI2SN9a
	Dto6szsL6GQigtbPhxZCJr9Su8IUZksopnlsoELgZ7LuDD9TLHt9BYRgDCb7sqy3I+a7CdYW0z1
	55HpQdecY8YOOpLYdVESZZimcollZTM+frWr3xShVPGWVsJIu7LeIEXYJFvsorTMutw==;
Message-Instance: m=1; h=sha256:9qOqZLqPBFhh6htMgHI2/eCSbGrQnqz55E5ZlgKX
	ovg=:yeeQmCjADpayxP0+rciXeHt7LFVzKOAokb56nhGvl4I=;
DKIM2-Signature: i=1; m=1; t=1796937972; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:E21FlIej5AdFDdW+
	dKbKDCi2/4siVpypjAvNC3psIZuZOEBRtXx+uT/Vqc2ZVjvLefvz51aFa96HjdJyWsCUBQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAsZJjc=|v2-rsa-20261206:rsa-sha256:ezrcmAD36JeiLzy/NS2b4w+MnjCH
	xMMuoVkM8libkyWNXNTsTR+tU0aRR219neBFgprYg7y1TuJJciv13jVYo+IBipwdHDdpKfpZ
	FPJY5d3rxo10BNVN5Ejqy6c7j4QAaC3tyoPTEeTEx6Rcuxni9mb9eBj9Rv6zuXXOuemUBDoI
	6qB1rIiJzsza5IQLd0qpTa6kk3gt9oWA3OxrU5gV+ybXoxaCiE0caHR7rBobNfG6mtkD1EgC
	Cgddq33MsaTaHh+Jb2UGcSZ2OhLvBHl3zffin20OLsbG2S4/GRy1cYbU0lwm/GA8QTc/vzDW
	7AFBhKJvTqLobyvnPVY4Ut2obg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:04 +0300
Subject: [PATCH v2 10/14] net: ipa: add support for IPA v2 microcontroller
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
Message-Id: <20261211-qcom-ipa2-support-v2-10-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
In-Reply-To: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=17584;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=yeeQmCjADpayxP0+rciXeHt7LFVzKOAokb56nhGvl4I=;
 b=jNUTe7c+nbp28ilGhMG84F2JJveLZyiOcclFp/S60rNA+OitZdV1aBdf4VGPLKpywDV5kd8AS
 wI0FsUufXYlAuJOk5ZaBDnll9e0gDcz07GrtF24dFgR2K8WVq7jF797
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x uses the same AP/microcontroller shared memory block as v3.x.
The v2 layout has no high 32 bits of the command parameter, but has an
extra reserved field after event_param, so response through event_param
sit four bytes lower than in v3 while first_error_address onward are at
the same offsets; the reserved fields are placed differently.  Add a v2
arm to the ipa_uc_mem_area union and access members through the
UC_FIELD() macro, which selects the arm matching the IPA version.

Also signal QMI readiness from the microcontroller response handler.
With IPA v2.x the modem does not send a DRIVER_INIT_COMPLETE request,
so the uC INIT_COMPLETED response is the only source of uc_ready;
without the signal the QMI handshake never completes and the netdev
never comes up.  The response handler changes apply to all versions:
accept an INIT_COMPLETED response even when no SSR "before powerup"
event armed a proxy power reference (the modem can boot and load the
uC before the driver probes), and ignore duplicate responses once the
uC is loaded.  A INIT_COMPLETED that arrived before the interrupt was
enabled is recovered by ipa_uc_check_ready(), called from ipa_setup()
before the QMI setup so the INIT_DRIVER request sees the up-to-date
uc_loaded flag; it delegates to the same response handler.  A uC that
is already loaded is not reloaded on modem SSR (the INIT_DRIVER request
skips the uC load), so ipa_uc_power() does not take the proxy power
reference in that case - nothing would drop it.

This adds the first IPA IRQ-thread -> QMI edge.  On IPA v2.x the UC
response handler is the only source of uc_ready, so quiesce the
microcontroller interrupts (mask them and synchronize_irq()) at the
start of ipa_remove(), before the modem is stopped: a response
interrupt landing later would reach released QMI handles, or restart
the netdev after ipa_remove() has stopped it, leaving it pointing at
the freed IPA structure.  Quiescing before the stop closes that window
as well: an in-flight handler's ipa_modem_start() cannot get past its
state check while the modem is still running, and synchronize_irq()
waits for any handler already running.  ipa_uc_deconfig() later
tolerates the interrupts already being masked.

Document the two layouts in the kernel-doc for the union, and note in
ipa_qmi_ready() that the handshake flags are updated from several
contexts without a lock.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_interrupt.c |  14 ++++
 drivers/net/ipa/ipa_interrupt.h |  11 +++
 drivers/net/ipa/ipa_main.c      |  21 +++++
 drivers/net/ipa/ipa_qmi.c       |  12 +++
 drivers/net/ipa/ipa_uc.c        | 173 ++++++++++++++++++++++++++--------------
 drivers/net/ipa/ipa_uc.h        |  11 +++
 6 files changed, 183 insertions(+), 59 deletions(-)

diff --git a/drivers/net/ipa/ipa_interrupt.c b/drivers/net/ipa/ipa_interrupt.c
index 766b094eb069..7a2d94367ec6 100644
--- a/drivers/net/ipa/ipa_interrupt.c
+++ b/drivers/net/ipa/ipa_interrupt.c
@@ -177,6 +177,20 @@ void ipa_interrupt_disable(struct ipa *ipa, enum ipa_irq_id ipa_irq)
 	ipa_interrupt_enabled_update(ipa);
 }
 
+/* Mask the microcontroller interrupts and wait for any in-flight handler
+ * to complete.  The UC response handler signals the QMI layer (on v2.x
+ * the only source of uc_ready), so callers tearing down QMI state must
+ * quiesce the UC interrupts first: masking alone is not enough, because
+ * an already-running ipa_isr_thread() cached the enabled mask at entry
+ * and can still dispatch a UC interrupt.
+ */
+void ipa_interrupt_uc_quiesce(struct ipa *ipa)
+{
+	ipa_interrupt_disable(ipa, IPA_IRQ_UC_1);
+	ipa_interrupt_disable(ipa, IPA_IRQ_UC_0);
+	synchronize_irq(ipa->interrupt->irq);
+}
+
 void ipa_interrupt_irq_disable(struct ipa *ipa)
 {
 	disable_irq(ipa->interrupt->irq);
diff --git a/drivers/net/ipa/ipa_interrupt.h b/drivers/net/ipa/ipa_interrupt.h
index d11c4af14fa2..9ffb6da6001e 100644
--- a/drivers/net/ipa/ipa_interrupt.h
+++ b/drivers/net/ipa/ipa_interrupt.h
@@ -61,6 +61,17 @@ void ipa_interrupt_enable(struct ipa *ipa, enum ipa_irq_id ipa_irq);
  */
 void ipa_interrupt_disable(struct ipa *ipa, enum ipa_irq_id ipa_irq);
 
+/**
+ * ipa_interrupt_uc_quiesce() - Quiesce the microcontroller interrupts
+ * @ipa:	IPA pointer
+ *
+ * Masks the two microcontroller interrupt types and waits for any
+ * in-flight IPA IRQ handler to complete.  The UC response handler
+ * signals the QMI layer, so this must be called before tearing down
+ * the QMI handles.
+ */
+void ipa_interrupt_uc_quiesce(struct ipa *ipa);
+
 /**
  * ipa_interrupt_irq_enable() - Enable IPA interrupts
  * @ipa:	IPA pointer
diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 334d49457d21..1e97e07dd436 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -147,6 +147,14 @@ int ipa_setup(struct ipa *ipa)
 
 	ipa_endpoint_default_route_set(ipa, exception_endpoint->endpoint_id);
 
+	/* The uC may have signalled INIT_COMPLETED before we enabled the
+	 * interrupt; recover that so the QMI handshake can complete.  Do
+	 * this before the QMI setup: the service lookup there can
+	 * immediately trigger the INIT_DRIVER request, which must see
+	 * the up-to-date uc_loaded flag.
+	 */
+	ipa_uc_check_ready(ipa);
+
 	/* We're all set.  Now prepare for communication with the modem */
 	ret = ipa_qmi_setup(ipa);
 	if (ret)
@@ -964,6 +972,19 @@ static void ipa_remove(struct platform_device *pdev)
 	if (WARN_ON(ret < 0))
 		goto out_power_put;
 
+	/* Quiesce the microcontroller interrupts before stopping the modem:
+	 * on v2.x the UC response handler is the only source of uc_ready, and
+	 * a response interrupt landing later would reach the released QMI
+	 * handles - or restart the netdev after ipa_modem_stop() below,
+	 * leaving it pointing at the freed IPA structure.  Masking alone is
+	 * not enough (an already-running ipa_isr_thread() can still dispatch
+	 * a UC interrupt), so quiesce also waits for in-flight handlers;
+	 * with the modem still running, a racing ipa_modem_start() cannot
+	 * get past its state check.  ipa_uc_deconfig() runs later and
+	 * tolerates the interrupts already being masked.
+	 */
+	ipa_interrupt_uc_quiesce(ipa);
+
 	if (ipa->setup_complete) {
 		ret = ipa_modem_stop(ipa);
 		/* If starting or stopping is in progress, try once more */
diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 3a28c0cf691d..3408047beba2 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -135,6 +135,18 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
  * with the AP sending the modem an INIT_DRIVER request.  Within
  * that request, the uc_loaded flag will be zero (false) for an
  * initial boot, non-zero (true) for a subsequent (SSR) boot.
+ *
+ * Concurrency: the handshake flags are plain bools updated from
+ * several contexts without a lock - the QMI handle workqueues (the
+ * server callbacks and init_driver_work), probe (ipa_uc_check_ready())
+ * and the IPA UC interrupt thread (ipa_qmi_signal_uc_loaded()).  The
+ * handshake is one-shot and the flag transitions are effectively
+ * set-or-clear-once, so a racing update can at worst defer operation
+ * until the next modem event or send the INIT_COMPLETE indication
+ * twice.  Fully serializing ipa_qmi_ready() would require holding a
+ * lock across ipa_modem_start() and the data-format negotiation,
+ * which the QMI workqueues can also reach; the flags are deliberately
+ * left unsynchronized.
  */
 static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 {
diff --git a/drivers/net/ipa/ipa_uc.c b/drivers/net/ipa/ipa_uc.c
index dc7e92f2a4fb..e6dfbb1a1def 100644
--- a/drivers/net/ipa/ipa_uc.c
+++ b/drivers/net/ipa/ipa_uc.c
@@ -42,51 +42,71 @@
 #define IPA_SEND_DELAY		100	/* microseconds */
 
 /**
- * struct ipa_uc_mem_area - AP/microcontroller shared memory area
- * @command:		command code (AP->microcontroller)
- * @reserved0:		reserved bytes; avoid reading or writing
- * @command_param:	low 32 bits of command parameter (AP->microcontroller)
- * @command_param_hi:	high 32 bits of command parameter (AP->microcontroller)
- *
- * @response:		response code (microcontroller->AP)
- * @reserved1:		reserved bytes; avoid reading or writing
- * @response_param:	response parameter (microcontroller->AP)
- *
- * @event:		event code (microcontroller->AP)
- * @reserved2:		reserved bytes; avoid reading or writing
- * @event_param:	event parameter (microcontroller->AP)
- *
- * @first_error_address: address of first error-source on SNOC
- * @hw_state:		state of hardware (including error type information)
- * @warning_counter:	counter of non-fatal hardware errors
- * @reserved3:		reserved bytes; avoid reading or writing
- * @interface_version:	hardware-reported interface version
- * @reserved4:		reserved bytes; avoid reading or writing
+ * union ipa_uc_mem_area - AP/microcontroller shared memory area
+ * @v2:		IPA v2.x layout; no command_param_hi, so response,
+ *		response_param, event and event_param sit four bytes lower
+ *		than in the v3 layout
+ * @v3:		IPA v3.x layout
  *
  * A shared memory area at the base of IPA resident memory is used for
  * communication with the microcontroller.  The region is 128 bytes in
  * size, but only the first 40 bytes (structured this way) are used.
+ *
+ * The v2.x layout has no high 32 bits of command parameter, and
+ * instead has an extra reserved field after event_param: response
+ * through event_param therefore sit four bytes lower than in the
+ * v3.x layout, while first_error_address onward are at the same
+ * offsets in both arms.  The reserved fields are placed differently
+ * in each arm.  Access members only through the UC_FIELD() macro,
+ * which selects the arm matching the IPA version; reserved bytes
+ * must not be read or written.
  */
-struct ipa_uc_mem_area {
-	u8 command;		/* enum ipa_uc_command */
-	u8 reserved0[3];
-	__le32 command_param;
-	__le32 command_param_hi;
-	u8 response;		/* enum ipa_uc_response */
-	u8 reserved1[3];
-	__le32 response_param;
-	u8 event;		/* enum ipa_uc_event */
-	u8 reserved2[3];
-
-	__le32 event_param;
-	__le32 first_error_address;
-	u8 hw_state;
-	u8 warning_counter;
-	__le16 reserved3;
-	__le16 interface_version;
-	__le16 reserved4;
+union ipa_uc_mem_area {
+	struct {
+		u8 command;		/* enum ipa_uc_command */
+		u8 reserved0[3];
+		__le32 command_param;
+		u8 response;		/* enum ipa_uc_response */
+		u8 reserved1[3];
+		__le32 response_param;
+		u8 event;		/* enum ipa_uc_event */
+		u8 reserved2[3];
+
+		__le32 event_param;
+		__le32 reserved3;
+		__le32 first_error_address;
+		u8 hw_state;
+		u8 warning_counter;
+		__le16 reserved4;
+		__le16 interface_version;
+		__le16 reserved5;
+	} v2;
+	struct {
+		u8 command;		/* enum ipa_uc_command */
+		u8 reserved0[3];
+		__le32 command_param;
+		__le32 command_param_hi;
+		u8 response;		/* enum ipa_uc_response */
+		u8 reserved1[3];
+		__le32 response_param;
+		u8 event;		/* enum ipa_uc_event */
+		u8 reserved2[3];
+
+		__le32 event_param;
+		__le32 first_error_address;
+		u8 hw_state;
+		u8 warning_counter;
+		__le16 reserved3;
+		__le16 interface_version;
+		__le16 reserved4;
+	} v3;
 };
 
+#define UC_FIELD(_ipa, _field)					\
+	(*(((_ipa)->version >= IPA_VERSION_3_0) ?		\
+	   &(ipa_uc_shared(_ipa)->v3._field) :			\
+	   &(ipa_uc_shared(_ipa)->v2._field)))
+
 /** enum ipa_uc_command - commands from the AP to the microcontroller */
 enum ipa_uc_command {
 	IPA_UC_COMMAND_NO_OP		= 0x0,
@@ -117,7 +137,7 @@ enum ipa_uc_event {
 	IPA_UC_EVENT_LOG_INFO		= 0x2,
 };
 
-static struct ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
+static union ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
 {
 	const struct ipa_mem *mem = ipa_mem_find(ipa, IPA_MEM_UC_SHARED);
 	u32 offset = ipa->mem_offset + mem->offset;
@@ -128,22 +148,22 @@ static struct ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
 /* Microcontroller event IPA interrupt handler */
 static void ipa_uc_event_handler(struct ipa *ipa)
 {
-	struct ipa_uc_mem_area *shared = ipa_uc_shared(ipa);
 	struct device *dev = ipa->dev;
+	u32 event = UC_FIELD(ipa, event);
 
-	if (shared->event == IPA_UC_EVENT_ERROR)
+	if (event == IPA_UC_EVENT_ERROR)
 		dev_err(dev, "microcontroller error event\n");
-	else if (shared->event != IPA_UC_EVENT_LOG_INFO)
+	else if (event != IPA_UC_EVENT_LOG_INFO)
 		dev_err(dev, "unsupported microcontroller event %u\n",
-			shared->event);
+			event);
 	/* The LOG_INFO event can be safely ignored */
 }
 
 /* Microcontroller response IPA interrupt handler */
 static void ipa_uc_response_hdlr(struct ipa *ipa)
 {
-	struct ipa_uc_mem_area *shared = ipa_uc_shared(ipa);
 	struct device *dev = ipa->dev;
+	u32 response = UC_FIELD(ipa, response);
 
 	/* An INIT_COMPLETED response message is sent to the AP by the
 	 * microcontroller when it is operational.  Other than this, the AP
@@ -153,20 +173,30 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
 	 * We can drop the power reference taken in ipa_uc_power() once we
 	 * know the microcontroller has finished its initialization.
 	 */
-	switch (shared->response) {
+	switch (response) {
 	case IPA_UC_RESPONSE_INIT_COMPLETED:
-		if (ipa->uc_powered) {
-			ipa->uc_loaded = true;
-			ipa_power_retention(ipa, true);
+		if (ipa->uc_loaded)
+			break;
+		/* The modem can boot (and load the microcontroller) before
+		 * this driver probes, in which case no SSR "before powerup"
+		 * event has set uc_powered.  The uC-ready signal is what
+		 * completes the IPA QMI handshake on v2.x, so accept it
+		 * regardless, and only drop the power reference if we
+		 * actually took one.
+		 */
+		if (!ipa->uc_powered)
+			dev_dbg(dev, "uC ready before modem powerup event\n");
+		else
 			(void)pm_runtime_put_autosuspend(dev);
-			ipa->uc_powered = false;
-		} else {
-			dev_warn(dev, "unexpected init_completed response\n");
-		}
+		ipa->uc_powered = false;
+		ipa->uc_loaded = true;
+		ipa_power_retention(ipa, true);
+		dev_dbg(dev, "microcontroller ready; signalling QMI\n");
+		ipa_qmi_signal_uc_loaded(ipa);
 		break;
 	default:
 		dev_warn(dev, "unsupported microcontroller response %u\n",
-			 shared->response);
+			 response);
 		break;
 	}
 }
@@ -189,6 +219,22 @@ void ipa_uc_config(struct ipa *ipa)
 	ipa_interrupt_enable(ipa, IPA_IRQ_UC_1);
 }
 
+/* Pick up a uC INIT_COMPLETED response that arrived before this driver
+ * enabled its interrupt (for example, the modem booted long before ipa.ko
+ * was loaded).  The response stays in the shared area until the AP writes
+ * a new command, so it can be recovered here.
+ */
+void ipa_uc_check_ready(struct ipa *ipa)
+{
+	if (UC_FIELD(ipa, response) != IPA_UC_RESPONSE_INIT_COMPLETED)
+		return;
+
+	/* Run the normal response handler, which deals with the power
+	 * reference, the uc_loaded flag and signalling the QMI layer.
+	 */
+	ipa_uc_response_hdlr(ipa);
+}
+
 /* Inverse of ipa_uc_config() */
 void ipa_uc_deconfig(struct ipa *ipa)
 {
@@ -214,6 +260,15 @@ void ipa_uc_power(struct ipa *ipa)
 
 	if (already)
 		return;
+
+	/* If the microcontroller is already loaded, the INIT_DRIVER
+	 * request will tell the modem to skip the uC load, so no
+	 * INIT_COMPLETED response - and thus no drop of this reference -
+	 * will follow; don't take one.
+	 */
+	if (ipa->uc_loaded)
+		return;
+
 	already = true;		/* Only do this on first boot */
 
 	/* This power reference dropped in ipa_uc_response_hdlr() above */
@@ -229,16 +284,16 @@ void ipa_uc_power(struct ipa *ipa)
 /* Send a command to the microcontroller */
 static void send_uc_command(struct ipa *ipa, u32 command, u32 command_param)
 {
-	struct ipa_uc_mem_area *shared = ipa_uc_shared(ipa);
 	const struct reg *reg;
 	u32 val;
 
 	/* Fill in the command data */
-	shared->command = command;
-	shared->command_param = cpu_to_le32(command_param);
-	shared->command_param_hi = 0;
-	shared->response = 0;
-	shared->response_param = 0;
+	UC_FIELD(ipa, command) = command;
+	UC_FIELD(ipa, command_param) = cpu_to_le32(command_param);
+	if (ipa->version >= IPA_VERSION_3_0)
+		ipa_uc_shared(ipa)->v3.command_param_hi = 0;
+	UC_FIELD(ipa, response) = 0;
+	UC_FIELD(ipa, response_param) = 0;
 
 	/* Use an interrupt to tell the microcontroller the command is ready */
 	reg = ipa_reg(ipa, IPA_IRQ_UC);
diff --git a/drivers/net/ipa/ipa_uc.h b/drivers/net/ipa/ipa_uc.h
index 12997ecf5faa..5d0c875be7c2 100644
--- a/drivers/net/ipa/ipa_uc.h
+++ b/drivers/net/ipa/ipa_uc.h
@@ -41,6 +41,17 @@ void ipa_uc_deconfig(struct ipa *ipa);
  */
 void ipa_uc_power(struct ipa *ipa);
 
+/**
+ * ipa_uc_check_ready() - Recover a missed uC INIT_COMPLETED response
+ * @ipa:	IPA pointer
+ *
+ * If the modem (and its IPA microcontroller) started before this driver
+ * registered its interrupt handler, the INIT_COMPLETED response from the
+ * microcontroller can be missed.  The response remains readable in the
+ * microcontroller shared area, so look for it there.
+ */
+void ipa_uc_check_ready(struct ipa *ipa);
+
 /**
  * ipa_uc_panic_notifier()
  * @ipa:	IPA pointer

-- 
2.56.1

