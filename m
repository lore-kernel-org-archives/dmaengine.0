Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.228.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798540604;
	b=bY1FyzveJKx1tPP2i//x04bssUBAxqUPUv3OzJhBICD9a3MD/O9Y7+U4JgWHp2IG1218
	 LczbVKvEKgFLeBm4Wx4FCI2E3V+0FFNyxYTzAnYIyo4IU7eCHuVWq+gwV0jTwT7ng4RDt
	 x0kc2GEf7/N3d5TTIfe7btYsCKWaEKvsbc2WJIRnVFlMLJzoOe9K+4ibCAji/rCtsX4WT
	 OlOLZJBKMPeSZsHxAoENdhETsdwVnSE+AeOyhNbPGcpbk7ytm4sa+kVPETidg78RPDLVB
	 R5yRYLldB/b5Z/pNbq3Bw7GDkhgNttsFsiYU8tpjg8/yHBtVfp6dRK1xIwl56snvquw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540604;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Jol5lspj1TK6OxuoC6mw0WkBGJCAS4hBryGc0oLqi0I=;
	b=nXHZTEN68cHevL2uq1yvufB5SFj4NWmCSOtxALpyHKLgwN9fxF/k0dCzBjb9PRvPWJWw
	 Xxh2UXABEuRoss8ZYDu7fUrkrh5kXZBGK/59Hzia2nRJ/TcL6DuwR+x2TEJrlTo6AwQpO
	 j3vsx9p9UFlVoes37ITE6Gsy/oQE4SM5wS+5vg7NRjUHWGf8Wed02vF4Cik5vodlg9JRN
	 qZf3E6kv1Gze55foL5xdQRFv/JYwgDf1CwMLKkcYnblrFnpmpz/3xzJ6SuTjw71tCQhvY
	 4ubYieQ5yEoOU5EwutRgKyzo3Qa0YJK64f3p4vnk/RsEwinSg8czhJljgodUTE9yniA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=fail reason="signature verification failed" header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=vR1lEWUI;
	arc=fail smtp.remote-ip=52.101.228.2
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010002.outbound.protection.outlook.com [52.101.228.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9FF606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 10:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=vR1lEWUI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kqZ0aOyicm0P9ycypCku9ftPk/id4BgrhapMT1oVfm8YcLU9QUOvzJ1wmIGjHITSZ6R6cWopmXtHIiMkNyJLGaqi7jCDX94S3lBbTeIh1kDVP2F30SQcNbLeFArb2gdAnslLfYC7Xj7d6Z8clp0rxvwPCsJR8XQA89TLysL5sMYgHVqhZP/PlIlufevVjl9qR3ciMP+OsFv3BlKv9Izh4Zi1jxT46FSLxRIRQ6Ei7i8R1+TxEBsnJ1tEBPo/KmlAHIagwduMPTFgLNs0jJ0zTf2NdFl2am+/iClE7eTkIOpjHeej0lUlTPQk06tdga7LP2eY798/bEoGvs+Osz6tCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M8ePpWP0W4d3FCHtvojHsDlg/oPHvgQvWXZfTuu0qvg=;
 b=kQXFtDFUbxJy8V0WmhVO2nwy0jqcoCryFbnFIeftYptgx93mCW9PYX6gI8oingMa342V6i4ERUNv9sZkKScROh1h2ujybj9gE8bKeFN6rbH7mU+sCOorN+st2UDvIq4/T8KDKldq/KM3jfiVgu5Nlg/e5K2Te3lSC7MOXbFnV5Og+Pi6T5n6SR5dDNqZjJrgN1i+QdwezI2CRoRCmOXJ1z5F3mgtouiaLer04E8VeR7rSDF55+OQiYREID6P4dioEPuGauHLPeWF5NH2Ot1RwWhkzADOpd14woUqoofXTJdwp+z8jKtNSvSneum+WHgyu8t5LtyXgyIam+fK72+IzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M8ePpWP0W4d3FCHtvojHsDlg/oPHvgQvWXZfTuu0qvg=;
 b=vR1lEWUI5CVhzOrJ9DQpVfM0ShOwjIwGJoogln4Zy0ZRdEdDwq0PKidIi6SXQLV37R6Tb/CFW9DO3VqhwJwjEmtyCzfwgcJKO3AIopWREg5VWN46js7rLmcGOm3xH/6IHa2cGUxgL5bkOaN4cgXZVnBA3RoBL26AwwyVYR5UORk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14707.jpnprd01.prod.outlook.com
 (2603:1096:405:25f::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 10:36:40 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 10:36:40 +0000
Date: Tue, 29 Dec 2026 11:36:27 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org,
	wsa+renesas@sang-engineering.com
Subject: Re: [PATCH] dmaengine: sh: rz-dmac: calculate residue using CRSA/CRDA
Message-ID: <azONK9DMpudfa5f8@tom-desktop>
References: <20261223-tm-ssgrlpcsrc-3223-overrun-audio-v1-1-66a05e245434@bp.renesas.com>
 <sashiko-outbox-286368@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286368@kernel.org>
X-ClientProxiedBy: TY6P286CA0038.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::8) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY4PR01MB14707:EE_
X-MS-Office365-Filtering-Correlation-Id: 105f7b56-155d-46fa-d8eb-08df65979f7c
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|23010399003|366016|376014|261223233116899003|1800799024|11063799006|56012099006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	J5/gHBPrml7VAR3n671gEpR679v4o2LljlUOVJgg9mj8QHhvxChBN/RT9YN+kCeZKOGfobQabRhNa+V10RAqPhOtv1IUXLkjxItXN0XBdTLfDJGewCDdDd3YANB7FTTWXCPRzYVISB8a3iA1eFOJeZomhWGxyWS66B+aTjoi3uZ0kt1WO4Mk7CCzaN4XmwtkcxWyVHkSv/G0mtF/Ur0688lhWKl8KdjC4N9lL1MhmIXAdUjJucs9UoX6HmhcH3/krP5lv0KPpsJRvg+IBAjjC/d640JUiEOZc1aiaP92IVZO+aDBUqZY6LwOasgWGMMP1LWnOVNJKQxEUBCkJOo6bLhPNR/XANxitrNb+bUIq5dH8sjjSeyW0inoKfOfmNsJEMJPxRDH91MkRwu8yZNWE0r09iAO2zXJ47icxNg2Jm5nW94EnRrxxu8R1A7n8VdmhnlR1n6dyJaut9qbHOsog1CO7Vsju2qmehXZJqc4W/e7bywR53egKl64aDckgB5Z8f3FHz4Sn3K1Tb6fpFWXwqf3VOgJiZSPr82b50mqlf0EewInZo1rZ3sNpZIh6qbkItE6QLfez+ooc0IRZlZhPpg0ZHFaFVeJsV6e9ls69VJsVftffRYOe2xJpPt5+67SewxVrmGjip5V2VrKik8Iatpl1fL8GKr+cgVqkjWYsU8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(23010399003)(366016)(376014)(261223233116899003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?bHJr2+gkurcbBDPK67z5nc+s+F47YGWSmCWhly6FqrmtQXcKoBRrT4soeD?=
 =?iso-8859-1?Q?sbKD23De5PLXp6BBktm7jXGwwFF3bRSkgrGm5InJ/iB6KnnjDL+v3X7ZU4?=
 =?iso-8859-1?Q?Zf1HBHtJZqGJKBJ37J2PT7rQLSzHARQcueRaqDKfcgaBakEAa7W92ISBH4?=
 =?iso-8859-1?Q?Ty5M6Ydxpl+uQasSAiXrw5hO5Z2Juntfm0P0Tg5ev66Sp1mLUjEBglN/lJ?=
 =?iso-8859-1?Q?ubHKMzWTsXABeQxaNCRGMYslCcVOdij30+I4wXGQKFBoAbfy5vcwO26Caq?=
 =?iso-8859-1?Q?gt/1h8iYPOeWaAv6KBxXbMTRnzxXNNns0ceuTQUZ+ZJ+m7nDIkjF8o9mX9?=
 =?iso-8859-1?Q?PxBudUJBOfZ5xnbjCQF9RsCFSawyOsWN4N1ZMx0zLGyOmPS+r73XMOuiks?=
 =?iso-8859-1?Q?arG+KbMHj6cLXrJRmqlAceeCTTSCl3q++YzhHyPPid6aqI+Sd6wX1yDYfm?=
 =?iso-8859-1?Q?/m1FX3yzL9x9IOiCKgDD3jLV0jTLQZRw3Lk4zYMKaJy/B8k2s5Yq+cn7IF?=
 =?iso-8859-1?Q?kS+uPdZml/APVn150wARoTfcEQiCr9PPzot9YaQjy5OFM7wXdSysKIKpGW?=
 =?iso-8859-1?Q?qIlFchxV6hFRrxP9H2dyS/8NYk8ptULi4k3RXKYj8Wpx8BywIsZsgbGKtY?=
 =?iso-8859-1?Q?W5ASSSiXbq5VMAOVJfL/FligWN8O4dupyjZO4PJuhRCBignP7P0M2KkgMc?=
 =?iso-8859-1?Q?8kGJRvJJx3Ac+gexr+GHRAKA3SjN8zJnzJgAwAk6zdafqtxMo+1aLLLFw0?=
 =?iso-8859-1?Q?eBpjFNPVy/ZlkEwdpA36Ix9jiYfapvxN8TDaqDJ0PQnG7M1S9XGBlw0oTl?=
 =?iso-8859-1?Q?KNqDUNAy/0dR1mE7slT1GnFOLibnWpSKKvf6DpMvgG/YzAhNSDAuGFSD9p?=
 =?iso-8859-1?Q?FC1rI4RnM8u8zQTojIY62YpGtRjXaFFigNLg1dnVISY4a1cs+UFox00aV2?=
 =?iso-8859-1?Q?pgJQ/eoRDTTLRe0/C6Obj2HmNb2KgaEnuJP0/Q5x1ULz4fDUbz0cks5jGI?=
 =?iso-8859-1?Q?nLB9CjhLQcQPE7puekCrIb+xYXS2XfFi2WED2LDp8+gGPOkZkCf7F6Sj1T?=
 =?iso-8859-1?Q?9xFQ9W6qdicAF8kDoet0hBs++hqmhZJYfCa63Dkmmj9dqLpIHSTPdOsR+z?=
 =?iso-8859-1?Q?b7nizvWwbFu5qKkURoSeNNwgNS+o2U/Tck88CAuiqOlkdfhSoXM84pqDoS?=
 =?iso-8859-1?Q?3qOXaI4HmaH18Rrfw47U2mE2TmjiZEDGkKhL1dbwaRuNvV9XbjRX9lRYjQ?=
 =?iso-8859-1?Q?hZ4bQzOQPePZbz9++NaVw4aECRMPzK7JQMe8c0oxZi2yOzHWSwzO4Sf7a9?=
 =?iso-8859-1?Q?gOcFFJqU1NjqTVkpBV64sot7Yd2c9ZRSWT3BnGSwGqQxdmY7aMuwPXArIJ?=
 =?iso-8859-1?Q?mJLPsVRjv1hTNzKmnlFlMYz/eqsWKUXsfth1zcz1jak5g54Yqc1Rh6Huqj?=
 =?iso-8859-1?Q?RgEW+0m5QQziuBhp8doNISoRB/RzMQmwazdGmB7LByivkYjFnIebVQOkfm?=
 =?iso-8859-1?Q?pB8w0n3vpF9SPu+edQdwgUvfq2Ie48eR/m8pS2fyOGdE3jAXj92WwMN/B8?=
 =?iso-8859-1?Q?XfgGjnVDbsSulurHoSK1KTjlcvWPil2cseogjQK/4raPjqARkMKvjbloKW?=
 =?iso-8859-1?Q?I4rzFl6zbDU0QcjK2pWfhrN3RvLjE2MmYZL6tJourPSRgL68qiQwCe0Eia?=
 =?iso-8859-1?Q?+YdfUr2zBPPyNWrztcvaCdoa6u2Zwy/ZBybHMq2SVuB2cKiVvIG/IMiXnz?=
 =?iso-8859-1?Q?2KOji8nFVOVHN9qZd1atodpJNY/AJdIiGeN7Y4nFqFUIN63FLtc3xsFM0K?=
 =?iso-8859-1?Q?1ia1gIUfr68CC9PIxGa8vzAPaG8z1ryh6TNI9xy8i+4b2NkP4pEw?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 105f7b56-155d-46fa-d8eb-08df65979f7c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 10:36:40.1095
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ziD41wkyieALMxrjtQCiEymHTwW7YbO0XigAsnWuhZ9KpKAEdiiHCJMtXrx81r/cbR4+4I+0SUusnw40WGFTRhKZjqR10iyjOTdNGJx/edqqv/OzlFX1RCZxVA65Y4UF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14707

On Wed, Dec 23, 2026 at 04:19:15PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dmaengine: rz-dmac: 32-bit CRSA/CRDA wrap to zero fails residue
>   range check
> --
> 
> commit 887786c3a1b496a6806ad9933249c0a059018925
> Author: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> 
> dmaengine: sh: rz-dmac: calculate residue using CRSA/CRDA
> 
> This commit replaces CRTB with CRSA/CRDA when calculating the remaining
> bytes in the current LM descriptor in rz_dmac_calculate_residue_bytes_in_vd().
> 
> > diff --git a/drivers/dma/sh/rz-dmac.c b/drivers/dma/sh/rz-dmac.c
> > index adad6e34d16bb..576b0d5e7ee76 100644
> > --- a/drivers/dma/sh/rz-dmac.c
> > +++ b/drivers/dma/sh/rz-dmac.c
> 
> [ ... ]
> 
> > @@ -943,6 +945,24 @@ static u32 rz_dmac_calculate_residue_bytes_in_vd(struct rz_dmac_chan *channel,
> >  			return 0;
> >  	}
> >  
> > +	/*
> > +	 * Calculate the bytes remaining in the current LM descriptor from the
> > +	 * address that advances during the transfer.
> > +	 */
> > +	if (lmdesc->chcfg & CHCFG_DAD)
> > +		start = lmdesc->sa;
> > +	else
> > +		start = lmdesc->da;
> > +
> > +	residue = lmdesc->tb;
> > +
> > +	/*
> > +	 * Only take progress into account if CRSA and CRDA are in range based
> > +	 * on CRLA.
> > +	 */
> > +	if (craddr >= start && craddr - start <= lmdesc->tb)
> > +		residue -= craddr - start;
> 
> [Severity: Low]
> Can this range check reject a completed transfer when a 32-bit DMA buffer
> ends at 0xffffffff?
> 
> On RZ SoCs with RAM spanning the 4 GiB boundary (such as RZ/G3E), the page
> at 0xfffff000..0xffffffff is valid 32-bit DMA memory.  When the final beat
> wraps the 32-bit CRSA/CRDA register to 0, craddr >= start is false and the
> residue jumps back to lmdesc->tb instead of 0.
> 
> Relying on unsigned subtraction alone (craddr - start <= lmdesc->tb)
> handles the wraparound.

Mmmm Right.

I think we can drop "craddr >= start" check from the if statement.
The "craddr >= start" check is redundant and it wrongly rejects a buffer ending
at 0xffffffff.

As craddr and start variables are u32, "craddr - start" wraps to a large
value when craddr < start, so the "<= lmdesc->tb" check alone already
rejects that case.

I'll send v2 dropping the "craddr >= start" check.

Kind regards,
Tommaso


> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261223-tm-ssgrlpcsrc-3223-overrun-audio-v1-1-66a05e245434@bp.renesas.com?part=1
> 
