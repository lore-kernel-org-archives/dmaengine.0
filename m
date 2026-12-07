Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647607;
	b=kP6olaP2oI2yF4ySwgZBl0+Qlxpq1XROJ+XzZkpP4KtKUeITqCMSCSdSqmy+riAwjN/N
	 /TFeBi5/TZgPk0uHjrD/g/f3uDhj0D6R8EcRd5x3q+VpYdc4rx1olNJRZVhYBx4lcyVgY
	 gHXlnMRxMidcJ3vFX5NJfwk6YL+Bdr3AQMUNxrnIAVol3WYKDSkj7ngM8/VoqZOLrV9C2
	 KYqice+gfJKRSC3F7A8jVadDtg6mZ95BVFLNt2QnZtWRqFMc3wQs6SXKGgaDfQn7zbBCM
	 MozBGlw2HEM46SkjzXz8Nk2USy/rMw6hLu0ji4rPWO5AhRLvKHzi6Dz594P4T9lvLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647607;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WpaEkwAxch3963555hsNWDdWSZFFDSFKhgIu2iDfHOk=;
	b=abBsp6h9LMoE844ENjIN62fYyMz1Cftu+QeyTSGYD+n9ZE4nxYNWJzBsQbQf4QeWP4uX
	 ilib5BU7CMPaTO2HjX7rWGyEuCVAXAPL0LHfU4IBzlzxT6Fv5vynsdLCLRqWiVhfo5sRM
	 T3glZmJPLFOpaYOXp4J9vz6NCepKmVUxlffnsL5rcGV7PMEw2k9HAlz6N7TrPoQ/hnMtF
	 dEyNGPhqQgyReKr/p9BGFS8yrbwPw3RCEOLPzWhj6vBOanwFxfR02BjZinmpfC/fCGlmY
	 ZirQR+l/a+4/9YW9i/OF+nP7pppSBzLAoImPHUYuNxbBL2TsLtOi4wxZLk6Dt4Q0V9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DK4vAb3B;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=baHRK05C;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43622606A334;
	Mon,  7 Dec 2026 12:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43622606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DK4vAb3B;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=baHRK05C
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647595; bh=WpaEkwAxch3963555hsNWDd
	WSZFFDSFKhgIu2iDfHOk=; b=DK4vAb3BkUIqhEViPKZ3jsFVudHG5wCLAIjbh2CLcNUq96vGGd
	ejkLGAV10FJNGxE2EguZjr3hm+c4CFt1RXDQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647595; bh=WpaEkwAxch3963555hsNWDd
	WSZFFDSFKhgIu2iDfHOk=; b=baHRK05CvLp5qYaTzLYj4+Sk/zPnJb9+NCo7+7rvvg5Dj0dbbW
	2cX6G10rUFO5UrcraDGAqanZb8eiUyWJE6u3YjGo6bv/lYyEq9Ef7t7qifdgYzRXRwWNXrFtYwA
	GY7QrF+dsONprx6CfFFfxIuSPNQZo5LrTM4G/+nQZc48UAR064Cxn7w3xtYmqU7hBQ9/wxHhkXn
	XJ8aAAdX/cSWc/0zGFHWqWlarthabTUIYcdHMAk3UKsiZvaU0USzjkBWxYdgi4+41y5II0mvHWs
	/VyhJBtUNREJL1hLC6mZx7LstFex89TQ/i7UdR6GIRKiLArxiSoEh1j73a9HmEelSVw==;
Message-Instance: m=1; h=sha256:ZRlPBMDT7eIPnVOPCcPJZpw/9ElorsW83WD8Ds7a
	Zbc=:ITuW3pg8FEGAlNGNU0BGfwp7Pm2WeyUp3KOWWddworU=;
DKIM2-Signature: i=1; m=1; t=1796647595; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29t
	Pg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5l
	bC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2
	Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:aQ+THF2D7Dpj3IcOhj7e+RYFAJ3B77tKHDy+TZ+8
	dU/ydE17FVAb29XOnZkx+JeeEaGZBT/bvPwE+DrYXTIxCg==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:ctBQLrponLgY2xh1r0aC0Es7zUwAktVSJ6OxiHIlM7FVouBj
	RTE4wqUqs8XGnQXgzjUWeuC613pfeW8MQyyHAnQokMjaWJCHT47Pc9JDSF2HR6xRvfrPSq5y
	7p3VrOfXJup1uCawX3Wb1MRy7+6JfgTGS0IC9v6MNf5BNxd6OKMVy1kz6pHbqQkRgA5G2sFP
	Xu/tAH4fe9JxHpTZyqZa/eZvagAxf+XdD7oymY45ucSQX7ossv1jFWlIRF5W0bDCMxXbEzKH
	z3ODGtLz0reN2UZcCtFOGkrHjlUuRwiFeoshj0m8GoQ0baYug+91yv8HoO3YDOeOOQ13yEqw
	4O2Gvw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:31 +0300
Subject: [PATCH 01/16] net: ipa: add IPA v2.x version definitions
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
Message-Id: <20261207-qcom-ipa2-support-v1-1-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=4466;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=ITuW3pg8FEGAlNGNU0BGfwp7Pm2WeyUp3KOWWddworU=;
 b=JkclBb4zP581iOvJdX3VJDNVelcMnSmdInOs55ed8ykC578l9DKDElakzirv8G/7NFw9cKI1t
 B7SgQl10bEJC+Njyq/G8ASjW8VCKhTWdHk/9Cm5zntBM+7lKFotO+Ml
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x hardware uses BAM rather than GSI as its DMA transport, and its
IPA-resident table entries and command fields are 32 bits wide, unlike
the 64-bit GSI hardware that follows.

Add IPA_VERSION_2_0, IPA_VERSION_2_5 and IPA_VERSION_2_6L to enum
ipa_version, together with predicate macros to tell the two apart.
Extend struct ipa with the table and rule bookkeeping the v2.x table
setup will need: separate filter and route tables (including IPv6 filter
tables), per-IP-version uplink filter rule sets, a downlink match-all
rule, a pipe-5 route rule, a system header table and processing context,
and a zeroed system window.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa.h         | 39 +++++++++++++++++++++++++++++++++++++++
 drivers/net/ipa/ipa_version.h | 20 ++++++++++++++++++++
 2 files changed, 59 insertions(+)

diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index 7ef10a4ff35e..8ca577f15fb5 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -82,6 +82,37 @@ struct ipa {
 
 	dma_addr_t table_addr;
 	__le64 *table_virt;
+	/* Separate filter/route table content used on IPA v2.x */
+	dma_addr_t filter_table_addr;
+	void *filter_table_virt;
+	size_t filter_table_size;
+	dma_addr_t filter_table_addr_v6;
+	void *filter_table_virt_v6;
+	size_t filter_table_size_v6;
+	dma_addr_t ap_filter_rule_addr;
+	void *ap_filter_rule_virt;
+	/* Rule sets installed for the AP's uplink pipe, indexed by IP version */
+	void *modem_flt_rule_virt[2];
+	dma_addr_t modem_flt_rule_addr[2];
+	size_t modem_flt_rule_size[2];
+	/* Match-all rule set for the modem's TX (downlink to AP) pipe */
+	void *dl_flt_rule_virt;
+	dma_addr_t dl_flt_rule_addr;
+	size_t dl_flt_rule_size;
+	dma_addr_t pipe_5_route_rule_addr;
+	void *pipe_5_route_rule_virt;
+	/* System header table and processing context for the QMAP mux */
+	void *hdr_table_virt;
+	dma_addr_t hdr_table_addr;
+	size_t hdr_table_size;
+	void *proc_ctx_virt;
+	dma_addr_t proc_ctx_addr;
+	size_t proc_ctx_size;
+	dma_addr_t route_table_addr;
+	void *route_table_virt;
+	size_t route_table_size;
+	dma_addr_t ap_route_rule_addr;
+	void *ap_route_rule_virt;
 	u32 route_count;
 	u32 modem_route_count;
 	u32 filter_count;
@@ -110,6 +141,14 @@ struct ipa {
 	void *zero_virt;
 	size_t zero_size;
 
+	/* System (DRAM) header table used by IPA v2.x */
+	dma_addr_t system_hdr_addr;
+	void *system_hdr_virt;
+	size_t system_hdr_size;
+
+	/* Zeroed window mapped at the v2.x system table range */
+	struct page *system_window_page;
+
 	/* Bitmaps indicating endpoint state */
 	u32 endpoint_count;
 	u32 available_count;
diff --git a/drivers/net/ipa/ipa_version.h b/drivers/net/ipa/ipa_version.h
index c157c72a5bad..2ae7dd5165b2 100644
--- a/drivers/net/ipa/ipa_version.h
+++ b/drivers/net/ipa/ipa_version.h
@@ -10,6 +10,9 @@
 
 /**
  * enum ipa_version
+ * @IPA_VERSION_2_0:	IPA version 2.0
+ * @IPA_VERSION_2_5:	IPA version 2.5
+ * @IPA_VERSION_2_6L:	IPA version 2.6L
  * @IPA_VERSION_3_0:	IPA version 3.0/GSI version 1.0
  * @IPA_VERSION_3_1:	IPA version 3.1/GSI version 1.0
  * @IPA_VERSION_3_5:	IPA version 3.5/GSI version 1.2
@@ -29,8 +32,14 @@
  *
  * Defines the version of IPA (and GSI) hardware present on the platform.
  * Please update ipa_version_string() whenever a new version is added.
+ *
+ * IPA v2.x hardware uses BAM rather than GSI as its DMA transport, and its
+ * IPA-resident table entries and command fields are 32 bits wide.
  */
 enum ipa_version {
+	IPA_VERSION_2_0,
+	IPA_VERSION_2_5,
+	IPA_VERSION_2_6L,
 	IPA_VERSION_3_0,
 	IPA_VERSION_3_1,
 	IPA_VERSION_3_5,
@@ -49,6 +58,17 @@ enum ipa_version {
 	IPA_VERSION_COUNT,			/* Last; not a version */
 };
 
+/* IPA v2.x uses BAM; v3.0+ uses GSI as its DMA transport */
+#define IPA_HAS_GSI(version)		((version) > IPA_VERSION_2_6L)
+
+/* IPA v2.x hardware is 32-bit; v3.0+ is 64-bit */
+#define IPA_IS_64BIT(version)		((version) > IPA_VERSION_2_6L)
+
+/* True if the IPA version is in the inclusive range [from, to] */
+#define IPA_VERSION_RANGE(_version, _from, _to)				\
+	((_version) >= (IPA_VERSION_##_from) &&				\
+	 (_version) <= (IPA_VERSION_##_to))
+
 /* Execution environment IDs */
 enum gsi_ee_id {
 	GSI_EE_AP		= 0x0,

-- 
2.56.1

