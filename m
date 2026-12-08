Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734020;
	b=naECDTRmczPvx+6R9eMyiOrM9k15my4DxChLz9Y2btmziBsPJIvn2Dfw5hpuTWQr8Kx5
	 2egDcXJ9BD2go3sPN96tc7DSyCfyC78EYBMdnVWjChxkHq6+KnbWXyIgenlhPQ6WoS71B
	 32HlDuo38GKZmNoqOfMiaC5TZ7KjSaRZwmLbkng2P2SVjZnVkLU3LdP4u8QSzoJVLl22F
	 JCo5itgQIAfC/gZykwVfIuY4El+wNNfNyTO6n5He5lFeJAHq93qhzR8nz56u1jbRfnPwW
	 2627GhndMDoT3QaQVI6HgI6YGlNZbmpzQCdW3J9LnviHYOxsxIp7A3JB/DwlkOpyZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qdab+JF2GemwnbLoLCBBu6YbQL8hlktMMUk4SS5zIAE=;
	b=dzS8O/FDeyoA203ZHRRx/oo6oyLv/WDRIIO4QvZY89YVmFnNnFyZao8rfiH6P3btl3Cz
	 5QC/mXgrnzPI4IriALAZ4DFkH/aRw+slB8MIAQa3THE5ZIRyVijyTO05tNqqRMruCOi2K
	 xDyCYgcPFbldWrL65CAEPJj0NmkDKF0p9K7Pd913Q6j62vDmarZZgKEVOoQhA0Ni0SnZ5
	 lk/O4NQ0DWxn5VSUKf7n2gucCGM8dHDFs3fWhIdq6o5GgaCEQAXNzR4M09ES5dIM8sun+
	 dGhmLFQ0/mW6S3tnNxc65RML53wVC7iAEmXPAaPuJY6uq7znY7OYbbLX1C6cAB+05CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2c4BC9u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C23606A6AC;
	Tue,  8 Dec 2026 12:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2c4BC9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64FC91F00A10;
	Tue,  8 Dec 2026 12:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734019;
	bh=qdab+JF2GemwnbLoLCBBu6YbQL8hlktMMUk4SS5zIAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h2c4BC9uxI1uahuWzShhB53iNB59LcIua0d4kzYFziRj4kso6dXyIghNc6C6M/Qdn
	 6jABuY7GHxembX4qD1dY8obfy3V2t8cI0z+TJ6CM21wTy4f1rOiB1BmLzig9T4MzFz
	 N4vlzUW4fiZqsp0efwAue2yTpGEFaIXn4EL43cjBTk7C1+bB7wv79FLhO9Ez1uOTd0
	 W8TzooUBqYVLskpNTAJijX8N7TZqZ1fpPdL5GHO5uSvh+hgu1uBRwrMYuvtHuDT65a
	 qX/utZqHL8pwmRts6Lxcel5RejEqrmHrFdMFB6kQiuUqEkFpetGYAdeXu6TTwtAgWh
	 L4ZCzqNOVgO5g==
Message-ID: <sashiko-outbox-256504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/16] net: ipa: add IPA v2.x register definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-3-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-3-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:46:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: ipa: Makefile references nonexistent bam.o and
  ipa_data-v2.5.o
- [High] net: ipa: v2.x STATE_AGGR_ACTIVE/AGGR_FORCE_CLOSE collide with
  ENDP_INIT regs
- [Medium] net: ipa: ipa_reg_id_valid() accepts undefined v3.0+ regs on
  IPA v2.x
- [Low] net: ipa: undocumented channel_name in struct
  ipa_gsi_endpoint_data
- [Low] net: ipa: empty commit log and unrelated Makefile/ipa_data.h
  edits
- [Low] net: ipa: duplicate v2.5/v2.6L reg tables and dead v2.5
  V2_ENABLED_PIPES
--

commit 1902262abe59bd8cc5bbbefe57ae50b95b34ad16
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add IPA v2.x register definitions
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
The commit message has no body explaining the IPA v2.x register layout or
why COMP_SW_RESET, V2_ENABLED_PIPES, and the IPA v3.0+ checks are added to
ipa_reg_id_valid().  The diff also bundles Makefile and ipa_data.h changes
for BAM and hardware data that do not match the subject line.

> diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
> index 7bfab02b27b9b..4e64dd9170f92 100644
> --- a/drivers/net/ipa/Makefile
> +++ b/drivers/net/ipa/Makefile
> @@ -2,19 +2,19 @@
>  #
>  # Makefile for the Qualcomm IPA driver.
> =20
> -IPA_REG_VERSIONS	:=3D	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
> +IPA_REG_VERSIONS	:=3D	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
> =20
>  # Some IPA versions can reuse another set of GSI register definitions.
>  GSI_REG_VERSIONS	:=3D	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
> =20
> -IPA_DATA_VERSIONS	:=3D	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
> +IPA_DATA_VERSIONS	:=3D	2.5 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
> =20
>  obj-$(CONFIG_QCOM_IPA)	+=3D	ipa.o
> =20
>  ipa-y			:=3D	ipa_main.o ipa_power.o ipa_reg.o ipa_mem.o \
>  				ipa_table.o ipa_interrupt.o gsi.o gsi_reg.o \
>  				ipa_trans.o ipa_gsi.o ipa_smp2p.o ipa_uc.o \
> -				ipa_endpoint.o ipa_cmd.o ipa_modem.o \
> +				ipa_endpoint.o ipa_cmd.o ipa_modem.o bam.o \
>  				ipa_resource.o ipa_qmi.o ipa_qmi_msg.o \
>  				ipa_sysfs.o

[Severity: High]
Does this break compilation whenever CONFIG_QCOM_IPA is enabled?

Adding 2.5 to IPA_DATA_VERSIONS causes ipa-y to require
data/ipa_data-v2.5.o, and bam.o is added directly to ipa-y, while neither
drivers/net/ipa/bam.c nor drivers/net/ipa/data/ipa_data-v2.5.c exists at
this commit.  Those source files are added later in commit "net: ipa: add
support for using BAM as a DMA transport" and commit "net: ipa: add hw
config describing IPA v2.x hardware", so adding them here breaks
bisectability.

> diff --git a/drivers/net/ipa/ipa_data.h b/drivers/net/ipa/ipa_data.h
> index 3eb9dc2ce3398..15121d07e2c37 100644
> --- a/drivers/net/ipa/ipa_data.h
> +++ b/drivers/net/ipa/ipa_data.h
> @@ -128,6 +128,7 @@ struct ipa_gsi_endpoint_data {
>  	u8 channel_id;
>  	u8 endpoint_id;
>  	bool toward_ipa;
> +	const char *channel_name;	/* used only for BAM DMA channels */
> =20
>  	struct gsi_channel_data channel;
>  	struct ipa_endpoint_data endpoint;
> @@ -245,6 +246,8 @@ struct ipa_data {
>  	const struct ipa_power_data *power_data;
>  };
> =20
> +extern const struct ipa_data ipa_data_v2_5;
> +extern const struct ipa_data ipa_data_v2_6L;
>  extern const struct ipa_data ipa_data_v3_1;

[Severity: Low]
Is @channel_name missing from the kernel-doc comment for struct
ipa_gsi_endpoint_data?  Building with W=3D1 will warn about the undocumented
struct member, and both channel_name and the ipa_data_v2_5 /
ipa_data_v2_6L declarations belong in the commits that introduce BAM
support and v2.x hardware data.

> diff --git a/drivers/net/ipa/ipa_reg.c b/drivers/net/ipa/ipa_reg.c
> index 30bd69f4c147c..ef937fd09f02e 100644
> --- a/drivers/net/ipa/ipa_reg.c
> +++ b/drivers/net/ipa/ipa_reg.c
> @@ -16,6 +16,25 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa=
_reg_id reg_id)
>  	enum ipa_version version =3D ipa->version;
> =20
>  	switch (reg_id) {
> +	case COMP_SW_RESET:
> +		return version <=3D IPA_VERSION_2_6L;
> +
> +	/* The vendor register header lists this under 2.6/2.6L only */
> +	case V2_ENABLED_PIPES:
> +		return version =3D=3D IPA_VERSION_2_6L;
> +
> +	case CLKON_CFG:
> +	case QSB_MAX_WRITES:
> +	case QSB_MAX_READS:
> +	case SRC_RSRC_GRP_01_RSRC_TYPE:
> +	case SRC_RSRC_GRP_23_RSRC_TYPE:
> +	case DST_RSRC_GRP_01_RSRC_TYPE:
> +	case DST_RSRC_GRP_23_RSRC_TYPE:
> +	case ENDP_INIT_NAT:
> +	case ENDP_INIT_RSRC_GRP:
> +	case ENDP_INIT_SEQ:
> +		return version >=3D IPA_VERSION_3_0;
> +
>  	case FILT_ROUT_HASH_EN:
>  		return version =3D=3D IPA_VERSION_4_2;

[Severity: Medium]
Does ipa_reg_id_valid() still return true on IPA v2.x for six v3.0+
registers that are absent from ipa_regs_v2_5 and ipa_regs_v2_6L?

FILT_ROUT_HASH_FLUSH, SRC_RSRC_GRP_45_RSRC_TYPE,
DST_RSRC_GRP_45_RSRC_TYPE, SRC_RSRC_GRP_67_RSRC_TYPE,
DST_RSRC_GRP_67_RSRC_TYPE, and ENDP_FILTER_ROUTER_HSH_CFG all lack a
version >=3D IPA_VERSION_3_0 lower bound:

drivers/net/ipa/ipa_reg.c:ipa_reg_id_valid() {
	...
	case FILT_ROUT_HASH_FLUSH:
		return version < IPA_VERSION_5_0 && version !=3D IPA_VERSION_4_2;
	...
	case SRC_RSRC_GRP_45_RSRC_TYPE:
	case DST_RSRC_GRP_45_RSRC_TYPE:
		return version <=3D IPA_VERSION_3_1 ||
		       version =3D=3D IPA_VERSION_4_5 ||
		       version >=3D IPA_VERSION_5_0;

	case SRC_RSRC_GRP_67_RSRC_TYPE:
	case DST_RSRC_GRP_67_RSRC_TYPE:
		return version <=3D IPA_VERSION_3_1 ||
		       version >=3D IPA_VERSION_5_0;

	case ENDP_FILTER_ROUTER_HSH_CFG:
		return version < IPA_VERSION_5_0 &&
			version !=3D IPA_VERSION_4_2;
	...
}

Because reg_array[] in the v2.x tables extends up to IRQ_SUSPEND_INFO,
ipa_reg() passes both validity checks without warning and silently returns
NULL for these IDs, which reg_offset() turns into MMIO accesses at offset
0x0.  In addition, V2_ENABLED_PIPES is restricted to IPA_VERSION_2_6L here
even though ipa_reg-v2.5.c still defines it.

[ ... ]

> diff --git a/drivers/net/ipa/reg/ipa_reg-v2.5.c b/drivers/net/ipa/reg/ipa=
_reg-v2.5.c
> new file mode 100644
> index 0000000000000..2f5518766d77d
> --- /dev/null
> +++ b/drivers/net/ipa/reg/ipa_reg-v2.5.c

[ ... ]

> +/* Valid bits defined by ipa->available */
> +REG_STRIDE(STATE_AGGR_ACTIVE, state_aggr_active, 0x0000010c, 0x0004);

[ ... ]

> +/* Valid bits defined by ipa->available */
> +REG_STRIDE(AGGR_FORCE_CLOSE, aggr_force_close, 0x000001ec, 0x0004);

[ ... ]

> +REG_STRIDE_FIELDS(ENDP_INIT_CFG, endp_init_cfg, 0x000000c0, 0x0004);

[ ... ]

> +REG_STRIDE_FIELDS(ENDP_INIT_HDR_EXT, endp_init_hdr_ext, 0x000001c0, 0x00=
04);

[Severity: High]
Do the STATE_AGGR_ACTIVE and AGGR_FORCE_CLOSE offsets in both
ipa_reg-v2.5.c and ipa_reg-v2.6L.c collide with the per-endpoint ENDP_INIT
register ranges?

These two offsets appear to be carried over from ipa_reg-v3.1.c, where
per-endpoint registers start at 0x0800.  On IPA v2.x, per-endpoint
registers sit in 0x0070..0x050c with stride 0x0004 across 20 endpoints:
ENDP_INIT_CFG[19] is at 0x00c0 + 19 * 0x04 =3D 0x010c (STATE_AGGR_ACTIVE)
and ENDP_INIT_HDR_EXT[11] is at 0x01c0 + 11 * 0x04 =3D 0x01ec
(AGGR_FORCE_CLOSE).

During suspend of an aggregated RX endpoint (ipa_runtime_suspend() ->
ipa_endpoint_suspend_one() -> ipa_endpoint_suspend_aggr()),
ipa_endpoint_aggr_active() reads ENDP_INIT_CFG[19] instead of aggregation
state, and ipa_endpoint_force_close() writes to ENDP_INIT_HDR_EXT[11],
corrupting that endpoint's header configuration.

[ ... ]

> diff --git a/drivers/net/ipa/reg/ipa_reg-v2.6L.c b/drivers/net/ipa/reg/ip=
a_reg-v2.6L.c
> new file mode 100644
> index 0000000000000..f3635acdf1c7b
> --- /dev/null
> +++ b/drivers/net/ipa/reg/ipa_reg-v2.6L.c

[ ... ]

> +const struct regs ipa_regs_v2_6L =3D {
> +	.reg_count	=3D ARRAY_SIZE(reg_array),
> +	.reg		=3D reg_array,
> +};

[Severity: Low]
Can IPA v2.5 and v2.6L share a single register table, the way
IPA_VERSION_5_0 and IPA_VERSION_5_2 share ipa_regs_v5_0?

ipa_reg-v2.5.c and ipa_reg-v2.6L.c are identical except for the exported
struct name.  Sharing one table avoids duplicating the file and removes
the dead V2_ENABLED_PIPES entry from a v2.5-specific table (where
ipa_reg_id_valid() rejects it, though the comment in ipa_reg.h also says
IPA v2.x instead of IPA v2.6L).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D3
