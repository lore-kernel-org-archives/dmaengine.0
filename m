Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734018;
	b=SgyUqQTUVtC4oOwM/iRlpjgGYaPD1WflE4RIG0J6WY2Iuae5/JhQ8RMkAbTrWYbQK3qk
	 sD5fm2hPjU2WMsAAXr9JNa8XtuYiY22cauCO0pvgVT3UEbEUguwY53TaC8k6Hhjo8Vca8
	 oFcj+mH9KPYxJIkbL/NUTiye34Al9Itl8FJUbeR7Y6eZVxHBzZRoEfYQJxVKMamDXk+v7
	 6DH8tk9TVxy7RPDg+4z+h7Eukb93nJHwb/gEiJ2WdP3T1gN4/h8t11EekKdE8TZotqwdR
	 9ng/E+BTOWL8iDxPOZWHiYVIGVrOPzhw3DlpWWeQxRDPd0ltL8f+mMSFC6FcgduxLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+yUS0Y4vYFLIAAJjSsJqLNCIEluo5sSD/EqVDFpBNFo=;
	b=t6I56NIVrFz3sB+Lvmmnlq33V0tg50XKdsbKYP9bJ1wATPYTuG0xvFjJnredg9jeziF1
	 tIQ/ewoFxxxBZzip4DCEhhN0bueXB7nYIxhpr1cFpYa9AkEoudVLwuwV1TxRCgqo+7H4r
	 MFjOcvoUd4WGBQrBXMcbtgNJTvaVLVaCEaCVR/sp226X4QQn8wLeROqvHCwuWKL5WXJfp
	 ebGycmJNm7fsr6OY2uMs7Y5DxeiIncJpp8/EaSxryLAo24FpArHarhriUnVwC9BYfmfEw
	 o+ln6qJDIYitaQ9yV7rcX50vjhPdAmE3p2HOwRIjKsjRanwwvJ1uRgZXACOwKsOSaQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUSAOzBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B776D606A6AB;
	Tue,  8 Dec 2026 12:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUSAOzBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE2E1F0092B;
	Tue,  8 Dec 2026 12:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734018;
	bh=+yUS0Y4vYFLIAAJjSsJqLNCIEluo5sSD/EqVDFpBNFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BUSAOzBsF0j1yfRFxWHEIx3Lj3vCA07gfEiYGAUg1RNv0DbXfBMX7oZjTRqjfoQER
	 vGw2+Y2paRP/XjIKxe3J4yLRXhVparLC2sJ9uJ6oiHcmpV+JK3OJ9C3w3unLiWt+a4
	 gSs81taHtrLkO9vvQz3Zududimu9ixO56wBdL0etaWwmrQGJ8Hmrct2vT097MZDLdL
	 d0M/SpDJKlEF3SftfTBKsH2FxncbH/8gBu+9A1u7uJAdY/i96xvuWtJ8SBYvQbZRSj
	 vBB4SRiQy0CLhmU4TKXTquN4X9X6Awg6foK4JJEdQfdDloLsd98qpeceMRz1oXltx7
	 9tCAv9yvYnH+Q==
Message-ID: <sashiko-outbox-256502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/16] net: ipa: add IPA v2.x version definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-1-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-1-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:46:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] net: ipa: missing kernel-doc descriptions for 31 new struct ipa
  fields
- [Low] net: ipa: duplicate system header table fields in struct ipa
- [Low] net: ipa: unused IPA_VERSION_RANGE() macro in ipa_version.h
--

commit 1d85f465c5b57b8a64791e3b59da7ea0f3197746
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add IPA v2.x version definitions

This commit adds IPA v2.0, v2.5, and v2.6L entries and version predicate
macros to enum ipa_version, and adds IPA v2.x filter, route, header, and
processing context fields to struct ipa.

> diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
> index 7ef10a4ff35e1..8ca577f15fb52 100644
> --- a/drivers/net/ipa/ipa.h
> +++ b/drivers/net/ipa/ipa.h
> @@ -82,6 +82,37 @@ struct ipa {
> =20
>  	dma_addr_t table_addr;
>  	__le64 *table_virt;
> +	/* Separate filter/route table content used on IPA v2.x */
> +	dma_addr_t filter_table_addr;
> +	void *filter_table_virt;
> +	size_t filter_table_size;

[Severity: Low]
Should the 31 new IPA v2.x fields in struct ipa be added to the struct
ipa kernel-doc comment (or placed in a private section)?  Every existing
member is documented there, so leaving these out causes scripts/kernel-doc
and W=3D1 builds to emit 31 warnings.

[ ... ]

> +	dma_addr_t pipe_5_route_rule_addr;
> +	void *pipe_5_route_rule_virt;
> +	/* System header table and processing context for the QMAP mux */
> +	void *hdr_table_virt;
> +	dma_addr_t hdr_table_addr;
> +	size_t hdr_table_size;

[ ... ]

> @@ -110,6 +141,14 @@ struct ipa {
>  	void *zero_virt;
>  	size_t zero_size;
> =20
> +	/* System (DRAM) header table used by IPA v2.x */
> +	dma_addr_t system_hdr_addr;
> +	void *system_hdr_virt;
> +	size_t system_hdr_size;

[Severity: Low]
Do hdr_table_* and system_hdr_* duplicate the same IPA v2.x system header
table?  In commit "net: ipa: add support for IPA v2.x memory map",
ipa_mem_setup() passes system_hdr_addr to ipa_cmd_hdr_init_system_add().

Commit "net: ipa: add WAN filter rule handling" then allocates a second
buffer into hdr_table_* and calls ipa_cmd_hdr_init_system_add() again,
leaving the 2048-byte system_hdr_* DMA buffer unused until teardown.  A
single shared buffer would avoid the redundant allocation.

Separately, pipe_5_route_rule_* hardcodes a hardware pipe number in struct
ipa even though ipa_v2_dl_setup() resolves the endpoint via
IPA_ENDPOINT_AP_MODEM_RX.

Grouping the v2.x fields into a small DMA buffer struct or a dedicated
v2.x sub-struct would also avoid repeating (addr, virt, size) tuples in
inconsistent orders and make ownership clearer.

> diff --git a/drivers/net/ipa/ipa_version.h b/drivers/net/ipa/ipa_version.h
> index c157c72a5bad9..2ae7dd5165b24 100644
> --- a/drivers/net/ipa/ipa_version.h
> +++ b/drivers/net/ipa/ipa_version.h

[ ... ]

> +/* True if the IPA version is in the inclusive range [from, to] */
> +#define IPA_VERSION_RANGE(_version, _from, _to)				\
> +	((_version) >=3D (IPA_VERSION_##_from) &&				\
> +	 (_version) <=3D (IPA_VERSION_##_to))

[Severity: Low]
Is IPA_VERSION_RANGE() used anywhere?  Nothing in drivers/net/ipa/ calls
it across the entire series, and it evaluates _version twice if passed an
expression with side effects.  If nothing needs it, it can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D1
