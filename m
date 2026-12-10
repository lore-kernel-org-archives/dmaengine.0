Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937966;
	b=ImuYuMXcRPZqa47yyYuOouWt/YhqPETT3ld4bMoEPLAiw0X9iRl12oD1SgInnFdL4hvb
	 klssgz9rPPezTtAaeo0zcmhg0ZOdGWkqrDh0Q+9nz5vXKhMAChNV01oaD5xAsmwE1FgYL
	 5IBjfIHMoDoHgBtFYuIW9AzxP3tQxXyj+5MUUZllE2bOxPMDPsRuPX4gJ+6kyL3pLTjqC
	 Z17h4VvRJJfc6C88GIN6ouIQvdkJo3gJTCPx1SmI/QWw/NIvYeI00kV6Hr3AooqwGw2Fi
	 hmz0E5/3eBR8ei7MZ4k+ocOaBtKJlJzOzcWPfl4y/0fU+yicrdHYVkjUcYOhvjX6h0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937966;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IJvwx+4sIc37C8KNyFeWIyBms8Mr4loYb/CGCjkOkiU=;
	b=dtbEzGJXymg8HIMsuXFW9mYOY8lW9+UvSjhdHxutzzU9Xo5cvrzogVGnKNznVSkIEjZP
	 +J4E3l7aKoeKqwkH2+7hmNy6UgrVdb8ffVD6UdLnkEPgHQ+/3sDECaPTuE/qR7I2U8b1n
	 T22WJMSFXz3IUb5vjEP2ULE/fd+bWiizGNgJa7Nr/4y4sE0PvNFBuFe9BmgrDJPGCHtdA
	 GuFS/r4qtn4MpDx8YqSG/ld5Lld4Z6rABBD543hIde3v7yqCepZm2UyKOtardFReukIn0
	 FZcNr/kNchTmWmvZ8nVip+4pzmVlZWwslgEthA2YxHvVJ4fiZmDntvK+nF8YrR7V8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=1qpKz7ty;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=puXvbM0h;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB71606A31D;
	Thu, 10 Dec 2026 21:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=1qpKz7ty;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=puXvbM0h
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796937959; bh=IJvwx+4sIc37C8KNyFeWIyB
	ms8Mr4loYb/CGCjkOkiU=; b=1qpKz7tysyFOkWLj07c/yTNeDpZ93PKGOHPpRp556YUuKEBYtR
	Wx4CD9INC63fpU5s3IV0z2dIDpBoAm1p13AA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796937959; bh=IJvwx+4sIc37C8KNyFeWIyB
	ms8Mr4loYb/CGCjkOkiU=; b=puXvbM0hLNEuV9qpDJV+pWysmXGiL29LVbDag1UluedOkLdCGt
	OPhfCAkDSLKxW/4kQhAPaaZQtCrvivx2HCYC5FqLc/UfBPDSU2uUWhxZkftY8Ee8H+z51YiwokZ
	cl2DanLteg2REX1P8IgMOvlNile6u42hmXStuPAZ9flRaeg5abmux8+YbiYNt1v7l4n7zlf6HVC
	YQ0ucQ2fEEUatffYUS24R4wAklSotHrroxSZiys48xyJP0fSHgkvbIjII8OndI5umIZY67iZdnK
	/fXxBo1eKdP7NtyD2kH7H2TwK7uU7SfeW+IdRw/N04SBNOub69oZnOyRL6lju0vKvGQ==;
Message-Instance: m=1; h=sha256:XdH83iADzeLcx+jb41C2L1w4RLbld3CsSxcGGD31
	B9k=:c4WFPjiVciDGb1U+HSfizavzmNnRxPhHpXN38IsQk1k=;
DKIM2-Signature: i=1; m=1; t=1796937959; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxp
	bmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwu
	b3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5r
	ZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:jrtelYVX6FvMoZpDyJ7w
	l02qKd3ExKvpEnhj7lwNenEIqxOv6xdsmZ9JsPSJoUhpe3hfzcMdQEzQasZkgtzJCg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABAeL0A=|v2-rsa-20261206:rsa-sha256:DlFkyp9ZYvRaEwbjaZqvaG55rTxR
	oFG/pRLzvj0KuMkwlCns+oHsCGqrTp2ExpOc70Sno9cvCEvCoOFAE0qWA5xToJL8XIOu7+kK
	sfkYBj5u4EPUxv6ZIR5Yz93dmoYElJtjsF71GP2VZTCj5bJji9c7gQWYmzpT6CxS/qQZ7r+f
	Epummq2JaY3WHOLD4c1hgdABd3VRx1UC1Atn2PUyf0Io2KIeTnHWTh0hIPtSb081/7cKj3e/
	gmQKJBffZ4yhPBIROr5jPgGtGDW5eU8sCLVEf2TZg42eZI8SXbQmspjy+nevIy5vt3Ts3gRR
	+WkjgG2cO/xkb8pJJId6lIC4Ug==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH v2 00/14] net: ipa: ipa2 support
Date: Fri, 11 Dec 2026 00:25:54 +0300
Message-Id: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32QzW6DMBCEXyXyuVthUzDmlPeocvDPmmxV82MDS
 hXx7jUhUnPqcaSZ/XbmzhJGwsTa051FXCnR0Gch3k7MXnXfIZDLmolC1FwUEiY7BKBRC0jLOA5
 xBidVgyWqUjbIcm6M6On2uPl5OXRazBfaeT/0dESclgybD9sfK6MPEj9IRgdwYbnBFPQIdSOVl
 /6jqbxvV85ev3wmOa9ekxooBHSkZ4RKSl6WVkorsF3LPW10QsjuQHPOK4NGcCu4dlrmsrUSRrh
 aeVs1zjpeOW1qVGxvdaU0D/HnMVz+ZC/xz0YrhwJMY4vSSV8rJ85BU/9NPfXd+xA7dtm27ReCT
 3osjQEAAA==
X-Change-ID: 20261207-qcom-ipa2-support-d798e3e9378e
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=7192;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=c4WFPjiVciDGb1U+HSfizavzmNnRxPhHpXN38IsQk1k=;
 b=lb0FUSY8U5yyF6nABlgpLAP7XD3HiVZS8pWAwBqstB7n/WtVk1TmPFFw/AGEl2ZAGG4ZFkvny
 lCZalVmxdD0Dxlu6mYzJJu+dmlzB3bWifcilIjuYzCgG/ScPwDN5CKw
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

This series adds support for ipa2 to the existing ipa driver
It's a modernized version of this series: 
https://lore.kernel.org/netdev/09719f6e-a886-68b8-3fb9-cc0a92db41af@ieee.org/T/

Basic description:
IPA v2.x is the older version of the IPA hardware found on Qualcomm
SoCs. The biggest differences between v2.x and later versions are:
- 32 bit hardware (the IPA microcontroler is 32 bit)
- BAM (as opposed to GSI as a DMA transport)
- Changes to the QMI init sequence (described in the commit message)

The fact that IPA v2.x are 32 bit only affects us directly in the table
init code. However, its impact is felt in other parts of the code, as it
changes the size of fields of various structs (e.g. in the commands that
can be sent).

BAM support is already present in the mainline kernel, however it lacks
two things:
- Support for DMA metadata, to pass the size of the transaction from the
  hardware to the dma client
- Support for immediate commands, which are needed to pass commands from
  the driver to the microcontroller

Separate patch series have been created to deal with these (linked in 
deps).

This patch series adds support for BAM as a transport by refactoring the
current GSI code to create an abstract uniform API on top. This API
allows the rest of the driver to handle DMA without worrying about the
IPA version.

Testing:
This series was tested on the sdm660-xiaomi-clover-plus 
(not in mainline yet).
Pings are working, and web pages can be fetched using browser.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
Changes in v2:
- Addressed numerous issues reported by Sashiko.
- Switched ipa-bam configuration to runtime API (Konrad)
- Added missing commit messages
- Link to v1: https://patch.msgid.link/20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org

To: Alex Elder <elder@kernel.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: dmaengine@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Nickolay Goppen (14):
      net: ipa: add IPA v2.x version definitions
      net: ipa: refactor GSI code
      net: ipa: add IPA v2.x register definitions
      dmaengine: qcom: bam_dma: add a runtime configuration API
      net: ipa: add support for using BAM as a DMA transport
      net: ipa: add support for IPA v2.x commands and table init
      net: ipa: add support for IPA v2.x endpoints
      net: ipa: add support for IPA v2.x memory map
      net: ipa: add support for IPA v2.x in the driver's QMI interface
      net: ipa: add support for IPA v2 microcontroller
      net: ipa: add IPA v2.6L initialization sequence support
      dt-bindings: net: qcom,ipa: add support for MSM8953 and MSM8996 IPA
      net: ipa: add hw config describing IPA v2.x hardware
      arm64: dts: qcom: sdm630: add IPA node

 .../ABI/testing/sysfs-devices-platform-soc-ipa     |   11 +-
 .../devicetree/bindings/net/qcom,ipa.yaml          |  120 +-
 arch/arm64/boot/dts/qcom/sdm630.dtsi               |   91 ++
 drivers/dma/qcom/bam_dma.c                         |  265 ++++-
 drivers/net/ipa/Kconfig                            |    1 +
 drivers/net/ipa/Makefile                           |    8 +-
 drivers/net/ipa/bam.c                              |  789 +++++++++++++
 drivers/net/ipa/data/ipa_data-v2.5.c               |  265 +++++
 drivers/net/ipa/data/ipa_data-v2.6L.c              |  264 +++++
 drivers/net/ipa/gsi.c                              |  328 +++---
 drivers/net/ipa/gsi_reg.c                          |   12 +-
 drivers/net/ipa/gsi_reg.h                          |    8 +-
 drivers/net/ipa/ipa.h                              |   92 +-
 drivers/net/ipa/ipa_cmd.c                          |  253 +++--
 drivers/net/ipa/ipa_cmd.h                          |   31 +-
 drivers/net/ipa/ipa_data.h                         |    4 +
 drivers/net/ipa/{gsi.h => ipa_dma.h}               |  198 +++-
 .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |   70 +-
 drivers/net/ipa/ipa_endpoint.c                     |  298 ++++-
 drivers/net/ipa/ipa_endpoint.h                     |    8 +-
 drivers/net/ipa/ipa_gsi.c                          |   18 +-
 drivers/net/ipa/ipa_gsi.h                          |   12 +-
 drivers/net/ipa/ipa_interrupt.c                    |   47 +-
 drivers/net/ipa/ipa_interrupt.h                    |   11 +
 drivers/net/ipa/ipa_main.c                         |  131 ++-
 drivers/net/ipa/ipa_mem.c                          |  267 ++++-
 drivers/net/ipa/ipa_mem.h                          |    7 +
 drivers/net/ipa/ipa_modem.c                        |   18 +-
 drivers/net/ipa/ipa_power.c                        |    4 +-
 drivers/net/ipa/ipa_qmi.c                          |  550 ++++++++-
 drivers/net/ipa/ipa_qmi.h                          |   25 +
 drivers/net/ipa/ipa_qmi_msg.c                      |  555 +++++++++
 drivers/net/ipa/ipa_qmi_msg.h                      |  167 ++-
 drivers/net/ipa/ipa_reg.c                          |   57 +-
 drivers/net/ipa/ipa_reg.h                          |    3 +
 drivers/net/ipa/ipa_resource.c                     |    4 +
 drivers/net/ipa/ipa_smp2p.c                        |   51 +-
 drivers/net/ipa/ipa_sysfs.c                        |   28 +-
 drivers/net/ipa/ipa_table.c                        | 1188 ++++++++++++++++++--
 drivers/net/ipa/ipa_table.h                        |   21 +
 drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       |  190 ++--
 drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |   98 +-
 drivers/net/ipa/ipa_uc.c                           |  173 ++-
 drivers/net/ipa/ipa_uc.h                           |   11 +
 drivers/net/ipa/ipa_version.h                      |   15 +
 drivers/net/ipa/reg/ipa_reg-v2.6L.c                |  232 ++++
 include/linux/dma/qcom_bam_dma.h                   |   31 +
 47 files changed, 6119 insertions(+), 911 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-qcom-ipa2-support-d798e3e9378e
prerequisite-change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff:v1
prerequisite-patch-id: 71bdb8aa4d64bb86c63f2fe88794413dc18bd4fe
prerequisite-patch-id: 5c9324904715cf9f0229848b1eb04d78f1b9e8f0
prerequisite-patch-id: ee994a0a518d6ec629d3f643af49c15c946d142e
prerequisite-change-id: 20261115-qcom-bam-dma-immediate-577133c77c2e:v3
prerequisite-patch-id: 33929d9c5af2de3a7c15d2dd431525f963168b4e
prerequisite-patch-id: d14e7242c6ba1d837b46fb5d883b8a0f56910ff8
prerequisite-patch-id: 7f9837c7a121afd7eed55fe94869f0cc09b6a1fc

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>

