"
A Classifier represents a classification of instances according to their Features.
"
Class {
	#name : 'OPUMLClassifier',
	#superclass : 'OPUMLElement',
	#instVars : [
		'collaborationUses',
		'generalizations',
		'isAbstract',
		'isFinalSpecialization',
		'ownedTemplateSignature',
		'ownedUseCases',
		'powertypeExtents',
		'redefinedClassifiers',
		'representation',
		'substitutions',
		'templateParameter',
		'useCases'
	],
	#category : 'OpenPonk-UML-Metamodel-Classification',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Classification'
}

{ #category : 'operations' }
OPUMLClassifier >> allAttributes [
	"The query allAttributes gives an ordered set of all owned and inherited attributes of the Classifier. All owned attributes appear before any inherited attributes, and the attributes inherited from any more specific parent Classifier appear before those of any more general parent Classifier. However, if the Classifier has multiple immediate parents, then the relative ordering of the sets of attributes from those parents is not defined."
	
	"{OCL} result = (attribute->asSequence()->union(parents()->asSequence().allAttributes())->select(p | member->includes(p))->asOrderedSet())"
	
	| allAttributes |
	allAttributes := OrderedCollection new.
	allAttributes addAll: self attributes.
	self parents do: [ :each | allAttributes addAll: each allAttributes ].
	^ (allAttributes collect: [ :each | each -> 1 ]) asOrderedDictionary keys

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> allAttributesStub [
	"The query allAttributes gives an ordered set of all owned and inherited attributes of the Classifier. All owned attributes appear before any inherited attributes, and the attributes inherited from any more specific parent Classifier appear before those of any more general parent Classifier. However, if the Classifier has multiple immediate parents, then the relative ordering of the sets of attributes from those parents is not defined."
	
	"{OCL} result = (attribute->asSequence()->union(parents()->asSequence().allAttributes())->select(p | member->includes(p))->asOrderedSet())"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> allFeaturesStub [
	"The query allFeatures() gives all of the Features in the namespace of the Classifier. In general, through mechanisms such as inheritance, this will be a larger set than feature."
	
	"{OCL} result = (member->select(oclIsKindOf(Feature))->collect(oclAsType(Feature))->asSet())"
	
	self notYetImplemented

]

{ #category : 'operations' }
OPUMLClassifier >> allParents [
	"The query allParents() gives all of the direct and indirect ancestors of a generalized Classifier."
	
	"{OCL} result = (parents()->union(parents()->collect(allParents())->asSet()))"
	
	^ self parents union: (self parents flatCollect: #allParents)

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> allParentsStub [
	"The query allParents() gives all of the direct and indirect ancestors of a generalized Classifier."
	
	"{OCL} result = (parents()->union(parents()->collect(allParents())->asSet()))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> allRealizedInterfacesStub [
	"The Interfaces realized by this Classifier and all of its generalizations"
	
	"{OCL} result = (directlyRealizedInterfaces()->union(self.allParents()->collect(directlyRealizedInterfaces()))->asSet())"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> allSlottableFeaturesStub [
	"All StructuralFeatures related to the Classifier that may have Slots, including direct attributes, inherited attributes, private attributes in generalizations, and memberEnds of Associations, but excluding redefined StructuralFeatures."
	
	"{OCL} result = (member->select(oclIsKindOf(StructuralFeature))->
  collect(oclAsType(StructuralFeature))->
   union(self.inherit(self.allParents()->collect(p | p.attribute)->asSet())->
     collect(oclAsType(StructuralFeature)))->asSet())"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> allUsedInterfacesStub [
	"The Interfaces used by this Classifier and all of its generalizations"
	
	"{OCL} result = (directlyUsedInterfaces()->union(self.allParents()->collect(directlyUsedInterfaces()))->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLClassifier >> attributes [
	"All of the Properties that are direct (i.e., not inherited or imported) attributes of the Classifier."
	self == self identity ifFalse: [ ^ self identity attributes ].
	^ #(  )
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLClassifier >> collaborationUses [
	"The CollaborationUses owned by the Classifier."
	^ collaborationUses ifNil: [ collaborationUses := (OPUMLToManyLinks on: self identity) slotSelector: #collaborationUses; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLClassifier >> collaborationUses: aCollaborationUse [
	"The CollaborationUses owned by the Classifier."
	self collaborationUses replaceAllWith: aCollaborationUse
]

{ #category : 'operations - stubs' }
OPUMLClassifier >> conformsToStub [
	"The query conformsTo() gives true for a Classifier that defines a type that conforms to another. This is used, for example, in the specification of signature conformance for operations."
	
	"{OCL} result = (if other.oclIsKindOf(Classifier) then
  let otherClassifier : Classifier = other.oclAsType(Classifier) in
    self = otherClassifier or allParents()->includes(otherClassifier)
else
  false
endif)"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> directlyRealizedInterfacesStub [
	"The Interfaces directly realized by this Classifier"
	
	"{OCL} result = ((clientDependency->
  select(oclIsKindOf(Realization) and supplier->forAll(oclIsKindOf(Interface))))->
      collect(supplier.oclAsType(Interface))->asSet())"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> directlyUsedInterfacesStub [
	"The Interfaces directly used by this Classifier"
	
	"{OCL} result = ((supplierDependency->
  select(oclIsKindOf(Usage) and client->forAll(oclIsKindOf(Interface))))->
    collect(client.oclAsType(Interface))->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing' }
OPUMLClassifier >> features [
	"Specifies each Feature directly defined in the classifier. Note that there may be members of the Classifier that are of the type Feature but are not included, e.g., inherited features."
	self == self identity ifFalse: [ ^ self identity features ].
	^ #(  )
]

{ #category : 'operations' }
OPUMLClassifier >> general [
	"The general Classifiers are the ones referenced by the Generalization relationships."
	
	"{OCL} result = (parents())"
	
	^ self parents

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> generalStub [
	"The general Classifiers are the ones referenced by the Generalization relationships."
	
	"{OCL} result = (parents())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLClassifier >> generalizations [
	"The Generalization relationships for this Classifier. These Generalizations navigate to more general Classifiers in the generalization hierarchy."
	^ generalizations ifNil: [ generalizations := (OPUMLToManyLinks on: self identity opposite: #specific:) slotSelector: #generalizations; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLClassifier >> generalizations: aGeneralization [
	"The Generalization relationships for this Classifier. These Generalizations navigate to more general Classifiers in the generalization hierarchy."
	self generalizations replaceAllWith: aGeneralization
]

{ #category : 'accessing' }
OPUMLClassifier >> generals [
	"The generalizing Classifiers for this Classifier."

	| result |
	result := OrderedCollection new.
	self generalizations do: [ :each | each general ifNotNil: [ :generalClassifier | result addIfNotPresent: generalClassifier ] ].
	^ result asArray
]

{ #category : 'operations - stubs' }
OPUMLClassifier >> hasVisibilityOfStub [
	"The query hasVisibilityOf() determines whether a NamedElement is visible in the classifier. Non-private members are visible. It is only called when the argument is something owned by a parent."
	
	"pre: {OCL} allParents()->including(self)->collect(member)->includes(n)"
	"{OCL} result = (n.visibility <> VisibilityKind::private)"
	
	self notYetImplemented

]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'operations - stubs' }
OPUMLClassifier >> inheritStub [
	"The query inherit() defines how to inherit a set of elements passed as its argument.  It excludes redefined elements from the result."
	
	"{OCL} result = (inhs->reject(inh |
  inh.oclIsKindOf(RedefinableElement) and
  ownedMember->select(oclIsKindOf(RedefinableElement))->
    select(redefinedElement->includes(inh.oclAsType(RedefinableElement)))
       ->notEmpty()))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> inheritableMembersStub [
	"The query inheritableMembers() gives all of the members of a Classifier that may be inherited in one of its descendants, subject to whatever visibility restrictions apply."
	
	"pre: {OCL} c.allParents()->includes(self)"
	"{OCL} result = (member->select(m | c.hasVisibilityOf(m)))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> inheritedMemberStub [
	"The inheritedMember association is derived by inheriting the inheritable members of the parents."
	
	"{OCL} result = (inherit(parents()->collect(inheritableMembers(self))->asSet()))"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLClassifier >> inheritedMembers [
	"All elements inherited by this Classifier from its general Classifiers."
	^ #(  )
]

{ #category : 'initialization' }
OPUMLClassifier >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Namespace.
		sharedGeneralizations at: #Type.
		sharedGeneralizations at: #TemplateableElement.
		sharedGeneralizations at: #RedefinableElement.
	}
]

{ #category : 'initialization' }
OPUMLClassifier >> initializeSharedGeneralizations [
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Type put: (OPUMLType newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TemplateableElement put: (OPUMLTemplateableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Classifier put: self.
]

{ #category : 'accessing' }
OPUMLClassifier >> isAbstract [
	"If true, the Classifier can only be instantiated by instantiating one of its specializations. An abstract Classifier is intended to be used by other Classifiers e.g., as the target of Associations or Generalizations."
	^ isAbstract ifNil: [ isAbstract := false ]
]

{ #category : 'accessing' }
OPUMLClassifier >> isAbstract: aBoolean [
	"If true, the Classifier can only be instantiated by instantiating one of its specializations. An abstract Classifier is intended to be used by other Classifiers e.g., as the target of Associations or Generalizations."
	isAbstract := aBoolean
]

{ #category : 'accessing' }
OPUMLClassifier >> isFinalSpecialization [
	"If true, the Classifier cannot be specialized."
	^ isFinalSpecialization ifNil: [ isFinalSpecialization := false ]
]

{ #category : 'accessing' }
OPUMLClassifier >> isFinalSpecialization: aBoolean [
	"If true, the Classifier cannot be specialized."
	isFinalSpecialization := aBoolean
]

{ #category : 'accessing - RedefinableElement' }
OPUMLClassifier >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLClassifier >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'operations - stubs' }
OPUMLClassifier >> isSubstitutableForStub [
	""
	
	"{OCL} result = (substitution.contract->includes(contract))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> isTemplateStub [
	"The query isTemplate() returns whether this Classifier is actually a template."
	
	"{OCL} result = (ownedTemplateSignature <> null or general->exists(g | g.isTemplate()))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> maySpecializeTypeStub [
	"The query maySpecializeType() determines whether this classifier may have a generalization relationship to classifiers of the specified type. By default a classifier may specialize classifiers of the same or a more general type. It is intended to be redefined by classifiers that have different specialization constraints."
	
	"{OCL} result = (self.oclIsKindOf(c.oclType()))"
	
	self notYetImplemented

]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self inheritedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLClassifier >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self collaborationUses do: [ :each | collectedElements addIfNotPresent: each ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self generalizations do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedTemplateSignature ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self substitutions do: [ :each | collectedElements addIfNotPresent: each ].
	self templateBindings do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing' }
OPUMLClassifier >> ownedTemplateSignature [
	"The optional RedefinableTemplateSignature specifying the formal template parameters."
	^ ownedTemplateSignature
]

{ #category : 'accessing' }
OPUMLClassifier >> ownedTemplateSignature: aRedefinableTemplateSignature [
	"The optional RedefinableTemplateSignature specifying the formal template parameters."
	| anOldOwnedTemplateSignature |
	anOldOwnedTemplateSignature := ownedTemplateSignature.
	ownedTemplateSignature := aRedefinableTemplateSignature.
	(OPUMLToOneLink on: self identity slot: #ownedTemplateSignature:)
		oppositeToOne: #classifier:;
		beComposite;
		updateFrom: anOldOwnedTemplateSignature to: ownedTemplateSignature
]

{ #category : 'accessing' }
OPUMLClassifier >> ownedUseCases [
	"The UseCases owned by this classifier."
	^ ownedUseCases ifNil: [ ownedUseCases := (OPUMLToManyLinks on: self identity) slotSelector: #ownedUseCases; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLClassifier >> ownedUseCases: anUseCase [
	"The UseCases owned by this classifier."
	self ownedUseCases replaceAllWith: anUseCase
]

{ #category : 'accessing - ParameterableElement' }
OPUMLClassifier >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLClassifier >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - Type' }
OPUMLClassifier >> package [
	^ (sharedGeneralizations at: #Type) package
]

{ #category : 'accessing - Type' }
OPUMLClassifier >> package: aPackage [
	(sharedGeneralizations at: #Type) package: aPackage
]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLClassifier >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'operations' }
OPUMLClassifier >> parents [
	"The query parents() gives all of the immediate ancestors of a generalized Classifier."
	
	"{OCL} result = (generalization.general->asSet())"
	
	^ (self generalizations select: [ :each | each general isNotNil ] thenCollect: #general) asSet

]

{ #category : 'operations - stubs' }
OPUMLClassifier >> parentsStub [
	"The query parents() gives all of the immediate ancestors of a generalized Classifier."
	
	"{OCL} result = (generalization.general->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLClassifier >> powertypeExtents [
	"The GeneralizationSet of which this Classifier is a power type."
	^ powertypeExtents ifNil: [ powertypeExtents := OPUMLToManyLinks on: self identity opposite: #powertype: ]
]

{ #category : 'accessing' }
OPUMLClassifier >> powertypeExtents: aGeneralizationSet [
	"The GeneralizationSet of which this Classifier is a power type."
	self powertypeExtents replaceAllWith: aGeneralizationSet
]

{ #category : 'accessing - NamedElement' }
OPUMLClassifier >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing' }
OPUMLClassifier >> redefinedClassifiers [
	"The Classifiers redefined by this Classifier."
	^ redefinedClassifiers ifNil: [ redefinedClassifiers := (OPUMLToManyLinks on: self identity) slotSelector: #redefinedClassifiers; yourself ]
]

{ #category : 'accessing' }
OPUMLClassifier >> redefinedClassifiers: aClassifier [
	"The Classifiers redefined by this Classifier."
	self redefinedClassifiers replaceAllWith: aClassifier
]

{ #category : 'accessing - RedefinableElement' }
OPUMLClassifier >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedClassifiers asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLClassifier >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLClassifier >> representation [
	"A CollaborationUse which indicates the Collaboration that represents this Classifier."
	^ representation
]

{ #category : 'accessing' }
OPUMLClassifier >> representation: aCollaborationUse [
	"A CollaborationUse which indicates the Collaboration that represents this Classifier."
	| anOldRepresentation |
	anOldRepresentation := representation.
	representation := aCollaborationUse.
	(OPUMLToOneLink on: self identity slot: #representation:)
		supersetSelectors: #( #collaborationUses );
		updateFrom: anOldRepresentation to: representation
]

{ #category : 'subsetting' }
OPUMLClassifier >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #collaborationUses ifTrue: [ ^ #( #representation: ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLClassifier >> substitutions [
	"The Substitutions owned by this Classifier."
	^ substitutions ifNil: [ substitutions := (OPUMLToManyLinks on: self identity opposite: #substitutingClassifier:) slotSelector: #substitutions; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLClassifier >> substitutions: aSubstitution [
	"The Substitutions owned by this Classifier."
	self substitutions replaceAllWith: aSubstitution
]

{ #category : 'accessing - TemplateableElement' }
OPUMLClassifier >> templateBindings [
	^ (sharedGeneralizations at: #TemplateableElement) templateBindings
]

{ #category : 'accessing - TemplateableElement' }
OPUMLClassifier >> templateBindings: aTemplateBinding [
	(sharedGeneralizations at: #TemplateableElement) templateBindings: aTemplateBinding
]

{ #category : 'accessing' }
OPUMLClassifier >> templateParameter [
	"TheClassifierTemplateParameter that exposes this element as a formal parameter."
	^ templateParameter
]

{ #category : 'accessing' }
OPUMLClassifier >> templateParameter: aClassifierTemplateParameter [
	"TheClassifierTemplateParameter that exposes this element as a formal parameter."
	| anOldTemplateParameter |
	anOldTemplateParameter := templateParameter.
	templateParameter := aClassifierTemplateParameter.
	(OPUMLToOneLink on: self identity slot: #templateParameter:)
		oppositeToOne: #parameteredElement:;
		updateFrom: anOldTemplateParameter to: templateParameter
]

{ #category : 'accessing' }
OPUMLClassifier >> useCases [
	"The set of UseCases for which this Classifier is the subject."
	^ useCases ifNil: [ useCases := OPUMLManyToManyLinks on: self identity opposite: #subjects ]
]

{ #category : 'accessing' }
OPUMLClassifier >> useCases: anUseCase [
	"The set of UseCases for which this Classifier is the subject."
	self useCases replaceAllWith: anUseCase
]

{ #category : 'accessing - PackageableElement' }
OPUMLClassifier >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLClassifier >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
