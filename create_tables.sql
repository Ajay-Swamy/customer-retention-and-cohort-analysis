-- Name: currencyexchange; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.currencyexchange (
    date date NOT NULL,
    fromcurrency character varying(10) NOT NULL,
    tocurrency character varying(10) NOT NULL,
    exchange double precision
);


ALTER TABLE public.currencyexchange OWNER TO postgres;

--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customerkey integer NOT NULL,
    geoareakey integer,
    startdt date,
    enddt date,
    continent character varying(50),
    gender character varying(10),
    title character varying(20),
    givenname character varying(50),
    middleinitial character varying(5),
    surname character varying(50),
    streetaddress character varying(100),
    city character varying(50),
    state character varying(50),
    statefull character varying(100),
    zipcode character varying(20),
    country character varying(50),
    countryfull character varying(100),
    birthday date,
    age integer,
    occupation character varying(100),
    company character varying(100),
    vehicle character varying(100),
    latitude double precision,
    longitude double precision
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: date; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.date (
    date date NOT NULL,
    datekey integer,
    year integer,
    yearquarter character varying(20),
    yearquarternumber integer,
    quarter character varying(10),
    yearmonth character varying(20),
    yearmonthshort character varying(20),
    yearmonthnumber integer,
    month character varying(20),
    monthshort character varying(10),
    monthnumber integer,
    dayofweek character varying(20),
    dayofweekshort character varying(10),
    dayofweeknumber integer,
    workingday integer,
    workingdaynumber integer
);


ALTER TABLE public.date OWNER TO postgres;

--
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    productkey integer NOT NULL,
    productcode integer,
    productname character varying(100),
    manufacturer character varying(100),
    brand character varying(50),
    color character varying(30),
    weightunit character varying(10),
    weight double precision,
    cost double precision,
    price double precision,
    categorykey integer,
    categoryname character varying(50),
    subcategorykey integer,
    subcategoryname character varying(50)
);


ALTER TABLE public.product OWNER TO postgres;

--
-- Name: sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sales (
    orderkey integer NOT NULL,
    linenumber integer NOT NULL,
    orderdate date,
    deliverydate date,
    customerkey integer,
    storekey integer,
    productkey integer,
    quantity integer,
    unitprice double precision,
    netprice double precision,
    unitcost double precision,
    currencycode character varying(10),
    exchangerate double precision
);


ALTER TABLE public.sales OWNER TO postgres;

--
-- Name: store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store (
    storekey integer NOT NULL,
    storecode integer,
    geoareakey integer,
    countrycode character varying(10),
    countryname character varying(50),
    state character varying(50),
    opendate date,
    closedate date,
    description character varying(100),
    squaremeters double precision,
    status character varying(20)
);


ALTER TABLE public.store OWNER TO postgres;

