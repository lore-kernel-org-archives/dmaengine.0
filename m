Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647611;
	b=gzedrUcyLb3bBmNtj0e7vFnkX421s+TfYJE9r4PqFTMY60kAk5yYJ8HAc7BH9eiZ46y8
	 rV/7pl395qnyzjh6UVEjxVB1epOjwYLbeiNH5E4R9+241K0J+9fD5Tr0TsmkrW2PEEcrD
	 0jJVxN7jHhekmnIRTKDmQrMp/O0g7mTd3Z/Q5PQuBQpcFlWWFGRUrPR2JqanJsT9SUrS2
	 mWB7qSyrLqFbSYuD9l+q1hog/t44p9VzMH1bsv1MWtVUJBlzDM+9hFZJXgVp1mvD8bnUN
	 HhUzh6UTB8vFDytfKUb5u3rQHWdfR43dCtxQz82l3qfDs9Hlv8FHluBCTSrXaIFRUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647611;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=55nT9JLS42eyAuksohBkb1h+NqT5EXOaDj0XWVirq7o=;
	b=V17Ta7w72T8whJ9FRuIWAWWjp1TBPsmtqRlsod/AlMyDt6wfzSs03n8RtF9sVf4TtufR
	 dGjUzT3pqyHiDdNfWZxFNxqBB4G2SM1anjNSxgVka39EXpcyZpUCVal4zLQppaiGQFeAT
	 1lYUXFGZyKZkVEMi28aIlq+3Hmp+fJ6+7cXcl9MvZmA1elkgOBIEyQxnH3Izn/jguoASH
	 XdMs10ysjGxzfZaDGLIEfjIOCE9rMfkGUx7Oi/IBNr8waqrSzjFCRcLrHPQnwJTTW3e7k
	 vP8uCKUt+DUXgUUaP5BEztjJ6EGubprdk0mE6GgkQimblGwMr5fYT/ypXWQjoge0olg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=q5g+AxpF;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="MHl/N+6m";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA252606A338;
	Mon,  7 Dec 2026 12:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA252606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=q5g+AxpF;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=MHl/N+6m
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647609; bh=55nT9JLS42eyAuksohBkb1h
	+NqT5EXOaDj0XWVirq7o=; b=q5g+AxpF4l/XVStdrd9eD2q0/RwXD9gkMBOo+IURzmJxgguJeT
	sGWY6xyRX/jVhK1oLDWQV4uj1m7+A6lSfQCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647609; bh=55nT9JLS42eyAuksohBkb1h
	+NqT5EXOaDj0XWVirq7o=; b=MHl/N+6mCpNYyARrinqd8uulaEmYqh6Ik7RkJUnDm0vFkIbRDG
	hFIxeoVK24+0N9VetbQLO34VzywuGNt9+rTfcdhl7zz+JGJmLY15D174+8zqe7N9INzz3VnqH9l
	lv/vx2u6m+SJvBwUCiM4d/IHcicKxYXTRgNWIfEI1xDK9MibdG7BuAPOYtoTfsLJ11Y+rCa/XHO
	QqtDpnYkLHiJCKPb0J1FBlNGRZUo5K5H+jWIzOTLkdVhVjSX28h9GR74kQ2UcqtlOTMeKc+eHkn
	jJatfG3IWmp2f9f9lOGF+eNRTfMRPbgHPxL0OQ5PPScAH8Rma9DMgA5Zzykk47cdtVQ==;
Message-Instance: m=1; h=sha256:JyazmN8wRmx4MolDcsqLsh1pZyACbcxGsb1OzzTI
	VfQ=:fZCf+UYB5ufXt6X3BFMvqrbMfMXFShICLpj7iA4k300=;
DKIM2-Signature: i=1; m=1; t=1796647609; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:aSD4VoOkXM7rg7T9
	Gr8r5Pf5434I7D3qqOAXRxg12+V+Fs5QkvHPkvVMPA/1jVs4R+q3JX1TUJDmYT1gjvKRDQ==|
	v2-mldsa44-20261206:mldsa44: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
	1uMAAAAAABQnOEs=|v2-rsa-20261206:rsa-sha256:NdRaxjPkgM3btQHxzScPh2yeO9Ke
	4D1SwBgTHeGxIcB/23MsX95o7DJgSxcOCIk52j/6YdA37ncJ+G7Ngofa8ugEWv8yDpiwxhFk
	1hKvjtfpoJsK+zX5uvHIbODCJhn83R0h8ChdHSYeZvBIXCLCSKKHwRfAGRjp50Xzq6lY1DIb
	TXcanyBmmTcmdhjIsM5lB3h6MoO4VOCnaQOcZVS+CKjc4lnhvqDdAn3DYZoBjAmv2JxoBDHf
	HO3u7r36v6Dn6KTRRl/g/wAstPbOyy2grB0FppTCw9idKqPjlhQD6D7FpITdVrQ0S6RCMHFB
	T3QGTjkfNGDtJuPL7la0hCioEw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:42 +0300
Subject: [PATCH 12/16] net: ipa: add support for IPA v2 microcontroller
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
Message-Id: <20261207-qcom-ipa2-support-v1-12-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=15291;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=fZCf+UYB5ufXt6X3BFMvqrbMfMXFShICLpj7iA4k300=;
 b=w/lj3JfFQ56DonIfrMIOz/05iPDePw4bj7rkLePDJ3oJWqZtjcoOl8A1tEMPahzXRTQ8sy+eD
 4gbjLaUTX/AC6OuSs4Pcbj2/MiPwmZKNJrBq98QkdSAuDBvxB+oWsDw
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x uses the same AP/microcontroller shared memory block as v3.x,
but without the high 32 bits of the command parameter: from response
onward its members sit four bytes lower, and the reserved fields are
placed differently.  Add a v2 arm to the ipa_uc_mem_area union and
access members through the UC_FIELD() macro, which selects the arm
matching the IPA version.

Also signal QMI readiness from the microcontroller response handler.
With IPA v2.x the modem does not send a DRIVER_INIT_COMPLETE request,
so the uC INIT_COMPLETED response is the only source of uc_ready;
without the signal the QMI handshake never completes and the netdev
never comes up.

This adds the first IPA IRQ-thread -> QMI edge, so quiesce the
microcontroller interrupts (mask them and synchronize_irq()) in
ipa_teardown() before the QMI handles are released: a response
interrupt landing after the release would reach released handles, or
restart the netdev after ipa_remove() has stopped it.

Document the two layouts in the kernel-doc for the union, and note in
ipa_qmi_ready() that the handshake flags are updated from several
contexts without a lock.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_interrupt.c |  14 ++++
 drivers/net/ipa/ipa_interrupt.h |  11 +++
 drivers/net/ipa/ipa_main.c      |  15 ++++
 drivers/net/ipa/ipa_qmi.c       |  12 +++
 drivers/net/ipa/ipa_uc.c        | 164 +++++++++++++++++++++++++---------------
 drivers/net/ipa/ipa_uc.h        |  11 +++
 6 files changed, 168 insertions(+), 59 deletions(-)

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
index 1b74943353b6..3c05fadbd452 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -152,6 +152,11 @@ int ipa_setup(struct ipa *ipa)
 	if (ret)
 		goto err_default_route_clear;
 
+	/* The uC may have signalled INIT_COMPLETED before we enabled the
+	 * interrupt; recover that so the QMI handshake can complete.
+	 */
+	ipa_uc_check_ready(ipa);
+
 	ipa->setup_complete = true;
 
 	dev_info(dev, "IPA driver setup completed successfully\n");
@@ -182,6 +187,16 @@ static void ipa_teardown(struct ipa *ipa)
 	/* We're going to tear everything down, as if setup never completed */
 	ipa->setup_complete = false;
 
+	/* Quiesce the microcontroller interrupts before releasing the QMI
+	 * handles: on v2.x the UC response handler is what signals the QMI
+	 * layer (uc_ready), so a response interrupt landing after
+	 * ipa_qmi_teardown() would reach released handles - or worse,
+	 * restart the netdev after ipa_remove() has stopped it and freed
+	 * the IPA structure.  ipa_uc_deconfig() runs later and tolerates
+	 * the interrupts already being masked.
+	 */
+	ipa_interrupt_uc_quiesce(ipa);
+
 	ipa_qmi_teardown(ipa);
 	ipa_endpoint_default_route_clear(ipa);
 	exception_endpoint = ipa->name_map[IPA_ENDPOINT_AP_LAN_RX];
diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index da59e3765ffe..7a9ec2c9f086 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -120,6 +120,18 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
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
index dc7e92f2a4fb..d127f21f4eee 100644
--- a/drivers/net/ipa/ipa_uc.c
+++ b/drivers/net/ipa/ipa_uc.c
@@ -42,51 +42,68 @@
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
+ * @v2:		IPA v2.x layout; no command_param_hi, so response, event
+ *		and event_param sit four bytes lower than in the v3 layout
+ * @v3:		IPA v3.x layout
  *
  * A shared memory area at the base of IPA resident memory is used for
  * communication with the microcontroller.  The region is 128 bytes in
  * size, but only the first 40 bytes (structured this way) are used.
+ *
+ * The v2.x layout has no high 32 bits of command parameter, so its
+ * members from response onward sit four bytes lower than in the v3.x
+ * layout, and the reserved fields are placed differently in each arm.
+ * Access members only through the UC_FIELD() macro, which selects the
+ * arm matching the IPA version; reserved bytes must not be read or
+ * written.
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
@@ -117,7 +134,7 @@ enum ipa_uc_event {
 	IPA_UC_EVENT_LOG_INFO		= 0x2,
 };
 
-static struct ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
+static union ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
 {
 	const struct ipa_mem *mem = ipa_mem_find(ipa, IPA_MEM_UC_SHARED);
 	u32 offset = ipa->mem_offset + mem->offset;
@@ -128,22 +145,22 @@ static struct ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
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
@@ -153,20 +170,30 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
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
@@ -189,6 +216,25 @@ void ipa_uc_config(struct ipa *ipa)
 	ipa_interrupt_enable(ipa, IPA_IRQ_UC_1);
 }
 
+/* Pick up a uC INIT_COMPLETED response that arrived before this driver
+ * enabled its interrupt (for example, the modem booted long before ipa.ko
+ * was loaded).  The response stays in the shared area until the AP writes
+ * a new command, so it can be recovered here.
+ */
+void ipa_uc_check_ready(struct ipa *ipa)
+{
+	if (ipa->uc_loaded)
+		return;
+
+	if (UC_FIELD(ipa, response) != IPA_UC_RESPONSE_INIT_COMPLETED)
+		return;
+
+	dev_dbg(ipa->dev, "uC INIT_COMPLETED found in shared area\n");
+	ipa->uc_loaded = true;
+	ipa_power_retention(ipa, true);
+	ipa_qmi_signal_uc_loaded(ipa);
+}
+
 /* Inverse of ipa_uc_config() */
 void ipa_uc_deconfig(struct ipa *ipa)
 {
@@ -229,16 +275,16 @@ void ipa_uc_power(struct ipa *ipa)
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

