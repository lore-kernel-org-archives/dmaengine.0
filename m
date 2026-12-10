Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937978;
	b=1qyYrVz+eADrjhf6NZchS6vaB4NGF6zzpqXhc6dBhCbuSlTkYmPN7iAdmwhbktfgNqCc
	 kIlskeF93ZvR6isCpju4tJ0v+xYNZb/YGIFS+anagcYO/Y6YCZXiPU7ZAcYJESVrTWqOg
	 bVSwp03Q5xdKe7aYkqbWv5MaD1U8/keAXFNIv5oE8vimzWgHNR1w98P8A2AhuUmjQQf76
	 VETQj3WMn9dDBdhGyNaC6fDq5OqNxRcoqqcWoTLWbYTJ22uur0B/R63RDm9QbuqRVaAbq
	 V7s+6i2aVU8koI+uoOCySHo+5MO3JYqVNJmMCgm6T2RiGs2Qj08133BjTbjZugRuPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937978;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p5tT9rMW11yT6pewvqPxZM62cocZf5G0Voxj5D/pWxs=;
	b=4vWDXUwddKE3PTjf/JQQK9Uky+WzYrRgJ7ySZMLEGzlIMWuZvvbYg9rF3PiPg4HvGbRY
	 OpYADySBMXuTCU/wEjnbkNddsiVVeDeuvR6R1am4FDg+oY6HLG//V5kJh9Mv4J3P2DWv8
	 P0sSAygKD1Ylt33gzeByopy2Q578DGDPMoLR+tSxQ3RvWuq/AcewTXf2K4oCjvTCodWA8
	 yTOxHkFjHmhfFCqB1cYkILyXDoRNXmBD3/JEoaOtcfNZ08uOeUwdrRYQjZi5yNVgp9YlJ
	 yzt4EWCKpBBwsd5n6qnSP2FlKIPeiGUQSlIVs52nObs4iCbYkrU0nny6omY/J0wc0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=2+91Jg5F;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=n6HxHFDI;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5735606A330;
	Thu, 10 Dec 2026 21:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5735606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=2+91Jg5F;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=n6HxHFDI
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937971; bh=p5tT9rMW11yT6pewvqPxZM6
	2cocZf5G0Voxj5D/pWxs=; b=2+91Jg5FHwWPbJ1ZSUvYvbQA0ioO7Y8pGgzuSFbnobBrGH0z0a
	92nueDiUTpNTRDpdH8+EENqvxFVGDfz9KiBw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937971; bh=p5tT9rMW11yT6pewvqPxZM6
	2cocZf5G0Voxj5D/pWxs=; b=n6HxHFDItJMQ7CcfJ4J3uvIAeGKygvDGZVzZul0qTIh4m288Zt
	YiaQ+EsQf6UJbc+C04cNxRkG92dQ9PGNd/bNQTNbrW9OsEdBmRi4olGMi3wYzsWHMY5+WuT6leS
	c+BXsmRFyeAJ8PXjfXrfnPqERQvgwTSaX14ge+W3rWQ9h/I4P36kJnvShbTHiE6HKd3ZxdqpA9G
	NbaYCr+VEmxQwUYyugKhA1IN8LkS5EZd8tA83+JXWPOn4Ly9B7+93qSvvx9/P407pRHk/tDodWx
	+RefkSuLQO/IA5te03LQKH4Wzk/lfAm/1DbwizXcHbJ3U3y9jTxdt32aLNRGpdfY2gA==;
Message-Instance: m=1; h=sha256:R6O01hFq0C6mnXcjodypJSuAptymikp4ZOd72mre
	m6U=:PW/gMbQLZoVBUdySKiYfygFWakKkRfbbOTnJiFdBrIM=;
DKIM2-Signature: i=1; m=1; t=1796937971; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQu
	Y29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtl
	cm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5l
	bEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:g70BCJMxR36GYyFrCiyJ/fZrBU4oBSqOxGeBL65I
	8RDrqXB6QVimhgLMSRZOyjUyRasn3N0lCArteJHdusv1Dg==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:mhQoVVzwl1GJkm/1Fiwuk5E9j6l4ojfwsfa608TtLBkqo4sb
	XQWAHlRT8Fm29HpMBJIje+GNEWI/2bgoJOeE+S9PtZ7oE31xB+FfEd0+2lXQteMyV2ze+YjC
	HMTsmYpnoXjQepPrEKMeMu6br48acWGxXtUHF6K+RXhGbjiz84U/mH1mXHD5ezjG51SzI1AG
	6C+15U5n1Sk7YzpcYHzZaNS+itsoisC0X4EP9ot7bnxk7kEzUxZcxtFcvgEswYZ/Utg5ZYMP
	3CmnPEU5Hef/u7H1i7QlJtyFWnIWR+PG/t21d7jT48KXZ5Iv7wXnhVB7oyNDuKOZYnroi9bh
	IYX0WA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:03 +0300
Subject: [PATCH v2 09/14] net: ipa: add support for IPA v2.x in the
 driver's QMI interface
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
Message-Id: <20261211-qcom-ipa2-support-v2-9-262afa3b27bc@mainlining.org>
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
 Sireesh Kodali <sireeshkodali1@gmail.com>, 
 Vladimir Lypak <vladimir.lypak@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=3172;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=PW/gMbQLZoVBUdySKiYfygFWakKkRfbbOTnJiFdBrIM=;
 b=VbrN+nGPipgG66MF2BBqf++bHZyuWBCE2bhk7Pb/lHWaaEbpIPPOYFIX6QBLB+uzldOdawi2W
 vGEz3yH4DcgDuijfGiE9WUZdRS6Djw4b7K1G2nLp4fq1jo/lKUDq1Xp
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

On IPA v2.x, the modem doesn't send a DRIVER_INIT_COMPLETED, so we have
to rely on the uc's IPA_UC_RESPONSE_INIT_COMPLETED to know when its
ready. We add a function here that marks uc_ready = true. This function
is called by ipa_uc.c when IPA_UC_RESPONSE_INIT_COMPLETED is handled
(the caller is added in the "add support for IPA v2 microcontroller"
patch).

The INIT_DRIVER request also has to tell the modem where the compression
(ZIP) table is.  IPA v2.6L keeps one in memory; report its location from
the memory map instead of hardcoding "nothing to report", so versions
without a ZIP region simply don't report it.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_qmi.c | 23 ++++++++++++++++++++++-
 drivers/net/ipa/ipa_qmi.h | 11 +++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index cd2320026fec..3a28c0cf691d 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -735,7 +735,12 @@ init_modem_driver_req(struct ipa_qmi *ipa_qmi)
 			req.hdr_proc_ctx_tbl_info.start + mem->size - 1;
 	}
 
-	/* Nothing to report for the compression table (zip_tbl_info) */
+	mem = ipa_mem_find(ipa, IPA_MEM_ZIP);
+	if (mem && mem->size) {
+		req.zip_tbl_info_valid = 1;
+		req.zip_tbl_info.start = ipa->mem_offset + mem->offset;
+		req.zip_tbl_info.end = ipa->mem_offset + mem->size - 1;
+	}
 
 	mem = ipa_mem_find(ipa, IPA_MEM_V4_ROUTE_HASHED);
 	if (mem && mem->size) {
@@ -935,6 +940,22 @@ int ipa_qmi_setup(struct ipa *ipa)
 	return ret;
 }
 
+/* With IPA v2.x the modem is not required to send a DRIVER_INIT_COMPLETE
+ * request to the AP.  We start operation as soon as the
+ * IPA_UC_RESPONSE_INIT_COMPLETED interrupt is triggered.
+ */
+void ipa_qmi_signal_uc_loaded(struct ipa *ipa)
+{
+	struct ipa_qmi *ipa_qmi = &ipa->qmi;
+
+	/* This is needed only on IPA v2.x */
+	if (ipa->version > IPA_VERSION_2_6L)
+		return;
+
+	ipa_qmi->uc_ready = true;
+	ipa_qmi_ready(ipa_qmi);
+}
+
 /* Tear down IPA QMI handles */
 void ipa_qmi_teardown(struct ipa *ipa)
 {
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index 8956118317d3..712eb9c85637 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -62,6 +62,17 @@ struct ipa_qmi {
  */
 int ipa_qmi_setup(struct ipa *ipa);
 
+/**
+ * ipa_qmi_signal_uc_loaded() - Signal that the UC has been loaded
+ * @ipa:		IPA pointer
+ *
+ * This is called when the microcontroller indicates that it is ready.
+ * On IPA v2.x the modem does not send a DRIVER_INIT_COMPLETED request,
+ * so the microcontroller's INIT_COMPLETED response is used to determine
+ * when the IPA is ready.
+ */
+void ipa_qmi_signal_uc_loaded(struct ipa *ipa);
+
 /**
  * ipa_qmi_wan_filters_install() - (Re)install the WAN downlink filters
  * @ipa:	IPA pointer

-- 
2.56.1

