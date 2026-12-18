JFLAGS=-cp .
JAR=jar
JAVA=java
JAVAC=javac
JAVACC=javacc

PARSEDIR=Parse
MJ_PARSER=MiniJavaParser

DEFAULT_JAVACCGEN = $(PARSEDIR)/SimpleCharStream.java \
	$(PARSEDIR)/ParseException.java \
	$(PARSEDIR)/Token.java \
	$(PARSEDIR)/TokenMgrError.java

MJ_JAVACCGEN = $(DEFAULT_JAVACCGEN) \
	$(PARSEDIR)/$(MJ_PARSER).java \
	$(PARSEDIR)/$(MJ_PARSER)Constants.java \
	$(PARSEDIR)/$(MJ_PARSER)TokenManager.java


# Project 4 - Parser + Type Checker (class descriptors)

ASTSRC = $(wildcard Absyn/*.java)

SEMANTSRC = $(wildcard Symbol/*.java Types/*.java Semant/*.java)

BACKSRC = $(wildcard Temp/*.java Tree/*.java Frame/*.java Riscv/*.java \
                     Translate/*.java Canon/*.java Assem/*.java Main/*.java)

all: $(PARSEDIR)/$(MJ_PARSER).java
	${JAVAC} ${JFLAGS} Parse/Main.java $(ASTSRC) $(SEMANTSRC) $(BACKSRC)

$(PARSEDIR)/$(MJ_PARSER).java: $(PARSEDIR)/$(MJ_PARSER).jj
	cd $(PARSEDIR); ${JAVACC} $(MJ_PARSER).jj;
	${JAVAC} ${JFLAGS} ${MJ_JAVACCGEN}

%.class : %.java
	${JAVAC} ${JFLAGS} $<

clean:
	rm -f $(BACKSRC:.java=.class) \
		$(MJ_JAVACCGEN) $(MJ_JAVACCGEN:.java=.class) \
		'$(PARSEDIR)/$(MJ_PARSER)$$JJCalls.class' \
		'$(PARSEDIR)/$(MJ_PARSER)$$LookaheadSuccess.class'
	find . -name "*.class" -delete

realclean: clean
	rm -f */*.class *~ */*~ *.jar