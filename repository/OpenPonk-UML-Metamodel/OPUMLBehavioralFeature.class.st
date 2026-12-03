"
A BehavioralFeature is a feature of a Classifier that specifies an aspect of the behavior of its instances.  A BehavioralFeature is implemented (realized) by a Behavior. A BehavioralFeature specifies that a Classifier will respond to a designated request by invoking its implementing method.
"
Class {
	#name : 'OPUMLBehavioralFeature',
	#superclass : 'OPUMLElement',
	#instVars : [
		'concurrency',
		'raisedExceptions',
		'isAbstract',
		'ownedParameterSets',
		'methods',
		'ownedParameters'
	],
	#category : 'OpenPonk-UML-Metamodel-Classification',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Classification'
}

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> concurrency [
	"Specifies the semantics of concurrent calls to the same passive instance (i.e., an instance originating from a Class with isActive being false). Active instances control access to their own BehavioralFeatures."
	^ concurrency ifNil: [ concurrency := OPUMLCallConcurrencyKind new sequential ]
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> concurrency: aCallConcurrencyKind [
	"Specifies the semantics of concurrent calls to the same passive instance (i.e., an instance originating from a Class with isActive being false). Active instances control access to their own BehavioralFeatures."
	concurrency := aCallConcurrencyKind
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - Feature' }
OPUMLBehavioralFeature >> featuringClassifier [
	"The Classifiers that have this Feature as a feature."
	self == self identity ifFalse: [ ^ self identity featuringClassifier ].
	^ nil
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'initialization' }
OPUMLBehavioralFeature >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Feature.
		sharedGeneralizations at: #Namespace.
	}
]

{ #category : 'initialization' }
OPUMLBehavioralFeature >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Feature put: (OPUMLFeature newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #BehavioralFeature put: self.
]

{ #category : 'operations - stubs' }
OPUMLBehavioralFeature >> inputParametersStub [
	"The ownedParameters with direction in and inout."
	
	"{OCL} result = (ownedParameter->select(direction=ParameterDirectionKind::_'in' or direction=ParameterDirectionKind::inout))"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> isAbstract [
	"If true, then the BehavioralFeature does not have an implementation, and one must be supplied by a more specific Classifier. If false, the BehavioralFeature must have an implementation in the Classifier or one must be inherited."
	^ isAbstract ifNil: [ isAbstract := false ]
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> isAbstract: aBoolean [
	"If true, then the BehavioralFeature does not have an implementation, and one must be supplied by a more specific Classifier. If false, the BehavioralFeature must have an implementation in the Classifier or one must be inherited."
	isAbstract := aBoolean
]

{ #category : 'operations - stubs' }
OPUMLBehavioralFeature >> isDistinguishableFromStub [
	"The query isDistinguishableFrom() determines whether two BehavioralFeatures may coexist in the same Namespace. It specifies that they must have different signatures."
	
	"{OCL} result = ((n.oclIsKindOf(BehavioralFeature) and ns.getNamesOfMember(self)->intersection(ns.getNamesOfMember(n))->notEmpty()) implies
  Set{self}->including(n.oclAsType(BehavioralFeature))->isUnique(ownedParameter->collect(p|
  Tuple { name=p.name, type=p.type,effect=p.effect,direction=p.direction,isException=p.isException,
              isStream=p.isStream,isOrdered=p.isOrdered,isUnique=p.isUnique,lower=p.lower, upper=p.upper }))
  )"
	
	self notYetImplemented

]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavioralFeature >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavioralFeature >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing - Feature' }
OPUMLBehavioralFeature >> isStatic [
	^ (sharedGeneralizations at: #Feature) isStatic
]

{ #category : 'accessing - Feature' }
OPUMLBehavioralFeature >> isStatic: aBoolean [
	(sharedGeneralizations at: #Feature) isStatic: aBoolean
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> methods [
	"A Behavior that implements the BehavioralFeature. There may be at most one Behavior for a particular pairing of a Classifier (as owner of the Behavior) and a BehavioralFeature (as specification of the Behavior)."
	^ methods ifNil: [ methods := OPUMLToManyLinks on: self identity opposite: #specification: ]
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> methods: aBehavior [
	"A Behavior that implements the BehavioralFeature. There may be at most one Behavior for a particular pairing of a Classifier (as owner of the Behavior) and a BehavioralFeature (as specification of the Behavior)."
	self methods replaceAllWith: aBehavior
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'operations - stubs' }
OPUMLBehavioralFeature >> outputParametersStub [
	"The ownedParameters with direction out, inout, or return."
	
	"{OCL} result = (ownedParameter->select(direction=ParameterDirectionKind::out or direction=ParameterDirectionKind::inout or direction=ParameterDirectionKind::return))"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedParameterSets do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedParameters do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> ownedParameterSets [
	"The ParameterSets owned by this BehavioralFeature."
	^ ownedParameterSets ifNil: [ ownedParameterSets := (OPUMLToManyLinks on: self identity) slotSelector: #ownedParameterSets; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> ownedParameterSets: aParameterSet [
	"The ParameterSets owned by this BehavioralFeature."
	self ownedParameterSets replaceAllWith: aParameterSet
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> ownedParameters [
	"The ordered set of formal Parameters of this BehavioralFeature."
	^ ownedParameters ifNil: [ ownedParameters := (OPUMLToManyLinks on: self identity) slotSelector: #ownedParameters; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> ownedParameters: aParameter [
	"The ordered set of formal Parameters of this BehavioralFeature."
	self ownedParameters replaceAllWith: aParameter
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLBehavioralFeature >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> raisedExceptions [
	"The Types representing exceptions that may be raised during an invocation of this BehavioralFeature."
	^ raisedExceptions ifNil: [ raisedExceptions := OrderedCollection new ]
]

{ #category : 'accessing' }
OPUMLBehavioralFeature >> raisedExceptions: aType [
	"The Types representing exceptions that may be raised during an invocation of this BehavioralFeature."
	raisedExceptions := aType
]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavioralFeature >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ #(  )
]

{ #category : 'accessing - RedefinableElement' }
OPUMLBehavioralFeature >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLBehavioralFeature >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
